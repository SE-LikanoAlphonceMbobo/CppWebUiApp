cmake_minimum_required(VERSION 3.15)
project(CppWebUiApp)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# --- Fetch Dependencies ---
include(FetchContent)

message(STATUS "Fetching nlohmann/json...")
FetchContent_Declare(
        nlohmann_json
        GIT_REPOSITORY https://github.com/nlohmann/json.git
        GIT_TAG        v3.11.2
)
FetchContent_MakeAvailable(nlohmann_json)

message(STATUS "Fetching cpp-httplib...")
FetchContent_Declare(
        cpp-httplib
        GIT_REPOSITORY https://github.com/yhirose/cpp-httplib.git
        GIT_TAG        v0.15.3
)
FetchContent_MakeAvailable(cpp-httplib)

# --- Define Executable ---
add_executable(CppWebUiApp main.cpp)

# --- Pass the source directory path to the C++ code ---
# This is the key fix for the 404 error. It creates a C++ macro
# WWW_ROOT_PATH that holds the full path to our project folder.
target_compile_definitions(CppWebUiApp PRIVATE WWW_ROOT_PATH="${CMAKE_SOURCE_DIR}")

# --- Explicitly add include directories for the IDE ---
# This makes sure the compiler and IDE can find the headers.
target_include_directories(CppWebUiApp PRIVATE
        ${nlohmann_json_SOURCE_DIR}/include
        ${cpp-httplib_SOURCE_DIR}
)

# --- Link Libraries ---
find_package(Threads REQUIRED)

# We link the system libraries that cpp-httplib depends on, not cpp-httplib itself.
# This is the correct way to handle a header-only library.
target_link_libraries(CppWebUiApp PRIVATE
        nlohmann_json::nlohmann_json
        Threads::Threads
)

# On Windows, we must also link the Winsock and Crypto libraries.
if(WIN32)
    target_link_libraries(CppWebUiApp PRIVATE ws2_32 crypt32)
endif()