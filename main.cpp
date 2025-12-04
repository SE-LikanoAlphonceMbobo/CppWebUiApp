#include <iostream>
#include <string>
#include <chrono>
#include <ctime>
#include <nlohmann/json.hpp>
#include <httplib.h>

// For convenience
using json = nlohmann::json;

// Helper function to get current timestamp as a string
std::string get_timestamp() {
    auto now = std::chrono::system_clock::now();
    std::time_t now_time = std::chrono::system_clock::to_time_t(now);
    std::tm now_tm;
#ifdef _WIN32
    localtime_s(&now_tm, &now_time); // Windows-safe version
#else
    localtime_r(&now_time, &now_tm); // POSIX-safe version
#endif
    std::ostringstream oss;
    oss << std::put_time(&now_tm, "%Y-%m-%d %H:%M:%S");
    return oss.str();
}

int main() {
    std::cout << "Starting C++ Web UI Backend..." << std::endl;

    httplib::Server svr;

    // --- API Endpoint 1: GET /api/status ---
    // The frontend will call this to get a status update.
    svr.Get("/api/status", [](const httplib::Request&, httplib::Response& res) {
        json response_data = {
                {"status", "Server is running"},
                {"timestamp", get_timestamp()}
        };
        res.set_content(response_data.dump(), "application/json");
    });

    // --- API Endpoint 2: POST /api/echo ---
    // The frontend will send data to this endpoint.
    svr.Post("/api/echo", [](const httplib::Request& req, httplib::Response& res) {
        // Parse the incoming JSON body
        json request_body = json::parse(req.body);
        std::string message = request_body.value("message", "");

        // Create a response JSON object
        json response_data = {
                {"echoed_message", message},
                {"server_received_at", get_timestamp()}
        };
        res.set_content(response_data.dump(), "application/json");
    });


    // --- File Serving ---
    // Mount the 'www' directory to be the root for web content.
    // We use the WWW_ROOT_PATH macro provided by CMake to find the correct directory.
    std::string www_path = std::string(WWW_ROOT_PATH) + "/www";
    std::cout << "Mounting web UI from: " << www_path << std::endl;
    svr.set_mount_point("/", www_path);

    // Start the server on localhost:8080
    std::cout << "Server started successfully!" << std::endl;
    std::cout << "Open your browser and go to: http://localhost:8080" << std::endl;
    std::cout << "Press Ctrl+C in this console to stop the server." << std::endl;

    svr.listen("localhost", 8080);

    return 0;
}