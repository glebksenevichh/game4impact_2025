import http.server
import os

os.chdir(os.path.join(os.path.dirname(__file__), "builds"))

handler = http.server.SimpleHTTPRequestHandler
handler.extensions_map.update({
    ".wasm": "application/wasm",
    ".pck": "application/octet-stream",
})

server = http.server.HTTPServer(("localhost", 8000), handler)
print("Serving at http://localhost:8000")
server.serve_forever()
