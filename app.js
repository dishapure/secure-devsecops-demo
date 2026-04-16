const http = require('http');

http.createServer((req, res) => {
  res.end("Secure Cloud Native Demo Running!");
}).listen(3000);