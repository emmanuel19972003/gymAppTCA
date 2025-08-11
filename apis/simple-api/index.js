// index.js (Your main application file)

import express from 'express';
import https from 'https'; // Import the built-in https module
import http from 'http';  
import fs from 'fs';       // Import fs to read certificate files
import EndPointsIndex from './endPointsIndex.js';

const app = express();
app.use(express.json()); // For parsing JSON request bodies

// --- HTTPS Configuration ---

// **IMPORTANT: Replace these paths with the actual paths to your certificate files**
const privateKeyPath = './certs/key.pem';  // Path to your private key
const certificatePath = './certs/cert.pem'; // Path to your certificate

// Check if certificate files exist (good practice)
if (!fs.existsSync(privateKeyPath) || !fs.existsSync(certificatePath)) {
    console.error("Error: SSL/TLS certificate files not found.");
    console.error("Please generate them (e.g., using OpenSSL for development) or provide valid paths.");
    console.error("Example: openssl genrsa -out certs/key.pem 2048");
    console.error("         openssl req -new -x509 -key certs/key.pem -out certs/cert.pem -days 365");
    process.exit(1); // Exit if certificates are missing
}

const httpsOptions = {
    key: fs.readFileSync(privateKeyPath),
    cert: fs.readFileSync(certificatePath),
    // If you have a chain certificate, add it here:
    // ca: fs.readFileSync('./certs/chain.pem')
};

const HTTPS_PORT = 3000; // Standard HTTPS port is 443, but 3000 is common for dev

// --- End HTTPS Configuration ---


// Instantiate all of my endpoints
const _ = new EndPointsIndex(app);  

// Optional: Redirect HTTP to HTTPS (Highly Recommended for Production)
// If you want to also run an HTTP server and redirect all traffic to HTTPS:
const HTTP_PORT = 80; // Standard HTTP port

app.listen(HTTP_PORT, () => {
    console.log(`HTTP server running on port ${HTTP_PORT}. Redirecting to HTTPS...`);
    // This is just a placeholder, actual redirection would involve another server instance
});

// Create the HTTPS server
https.createServer(httpsOptions, app).listen(HTTPS_PORT, () => {
    console.log(`HTTPS server listening on port ${HTTPS_PORT}`);
    console.log(`Access your API via: https://localhost:${HTTPS_PORT}`);
});

// --- Optional: HTTP to HTTPS Redirection ---
// For a proper HTTP to HTTPS redirection, you'd typically have a separate HTTP server
// that just redirects. Here's a simple example:

http.createServer((req, res) => {
    res.writeHead(301, { "Location": "https://" + req.headers['host'] + req.url });
    res.end();
}).listen(8080); // Listen on a different port for HTTP, e.g., 8080 or 80 if available
console.log('HTTP to HTTPS redirect server listening on port 8080');