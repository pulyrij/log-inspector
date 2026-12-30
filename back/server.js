import http from 'node:http';
import os from 'node:os';
import { initWS } from './ws.js';
import app from './app.js';

const PORT = 3000;

const server = http.createServer(app);
initWS(server);

server.listen(PORT, '0.0.0.0', () => {
    console.log(`Server running, port: ${PORT}`);
});