/**
 * Simple sample application for Capstone Project - CI/CD demo.
 * Exposes a couple of pure functions so they can be unit tested
 * and a tiny HTTP server so it can be containerised / deployed
 * to the Kubernetes sandbox.
 */
const http = require('http');

function add(a, b) {
  return a + b;
}

function greet(name) {
  if (!name) {
    throw new Error('name is required');
  }
  return `Hello, ${name}!`;
}

// Only start the server when run directly (not when required by tests)
if (require.main === module) {
  const server = http.createServer((req, res) => {
    res.writeHead(200, { 'Content-Type': 'text/plain' });
    res.end(greet('DevOps'));
  });

  const port = process.env.PORT || 3000;
  server.listen(port, () => {
    console.log(`Sample app listening on port ${port}`);
  });
}

module.exports = { add, greet };
