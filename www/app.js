// Get references to HTML elements
const getStatusBtn = document.getElementById('getStatusBtn');
const statusResult = document.getElementById('statusResult');
const echoForm = document.getElementById('echoForm');
const echoResult = document.getElementById('echoResult');

// --- Function to handle GET request ---
const fetchStatus = async () => {
    try {
        const response = await fetch('/api/status');
        if (!response.ok) {
            throw new Error(`HTTP error! Status: ${response.status}`);
        }
        const data = await response.json();
        statusResult.textContent = JSON.stringify(data, null, 2); // Pretty-print JSON
    } catch (error) {
        statusResult.textContent = `Error fetching status: ${error.message}`;
        statusResult.style.color = 'red';
    }
};

// --- Function to handle POST request ---
const sendMessage = async (message) => {
    try {
        const response = await fetch('/api/echo', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify({ message: message }),
        });
        if (!response.ok) {
            throw new Error(`HTTP error! Status: ${response.status}`);
        }
        const data = await response.json();
        echoResult.textContent = JSON.stringify(data, null, 2); // Pretty-print JSON
    } catch (error) {
        echoResult.textContent = `Error sending message: ${error.message}`;
        echoResult.style.color = 'red';
    }
};

// --- Event Listeners ---
getStatusBtn.addEventListener('click', fetchStatus);

echoForm.addEventListener('submit', (event) => {
    event.preventDefault(); // Prevent default form submission
    const messageInput = document.getElementById('messageInput');
    sendMessage(messageInput.value);
});