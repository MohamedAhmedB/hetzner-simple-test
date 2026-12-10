FROM python:3.12-alpine

RUN cat << 'EOF' > /app.py
from http.server import HTTPServer, BaseHTTPRequestHandler

class H(BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.end_headers()
        self.wfile.write(b"SUCCESS! Running from Docker on Hetzner!")

HTTPServer(("0.0.0.0", 8080), H).serve_forever()
EOF

EXPOSE 8080
CMD ["python3", "/app.py"]
