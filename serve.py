#!/usr/bin/env python3
import http.server
import socketserver
import sys
import os

PORT = int(os.environ.get("PORT", 3000))
os.chdir(os.path.dirname(os.path.abspath(__file__)))

class Handler(http.server.SimpleHTTPRequestHandler):
    def log_message(self, format, *args):
        sys.stderr.write("%s - %s\n" % (self.address_string(), format % args))

    def end_headers(self):
        self.send_header("Cache-Control", "no-store")
        super().end_headers()

socketserver.TCPServer.allow_reuse_address = True
try:
    with socketserver.TCPServer(("", PORT), Handler) as httpd:
        print(f"http://localhost:{PORT}", flush=True)
        httpd.serve_forever()
except OSError as e:
    if e.errno == 48:
        print(f"server already running on :{PORT}")
        sys.exit(0)
    raise
