#!/usr/bin/env python3
"""Local instructor-only Cloudx lab dashboard; Python standard library + OpenSSH.
Uses an already trusted SSH host and the instructor's existing private key.
Never expose this server to the network or use it for untrusted students.
"""
import argparse
import hmac
import html
from http.server import BaseHTTPRequestHandler, HTTPServer
import ipaddress
import json
from pathlib import Path
import secrets
import subprocess
from urllib.parse import parse_qs

def grade(key, address):
    command = ["ssh", "-o", "BatchMode=yes", "-o", "StrictHostKeyChecking=yes",
               "-o", "IdentitiesOnly=yes", "-o", "ConnectTimeout=8", "-i", str(key),
               "ec2-user@" + str(address), "sudo -n /usr/local/bin/cloudx-grade"]
    result = subprocess.run(command, capture_output=True, text=True, timeout=25, check=True)
    report, _ = json.JSONDecoder().raw_decode(result.stdout.lstrip())
    if report.get("challenge_id") != "linux-file-permissions-01" or report.get("max_score") != 100:
        raise ValueError("Unexpected assessment report.")
    return report

def render_report(report):
    e = lambda value: html.escape(str(value))
    rows = "".join("<li>" + ("&#10003; " if r["passed"] else "&#9675; ") +
                   e(r["criterion"]) + " — " + e(r["earned"]) + "/" + e(r["possible"]) + "</li>"
                   for r in report["rubric"])
    return ("<section><h2>" + e(report["score"]) + "/100</h2><p>" +
            e(report["feedback"]) + "</p><ul>" + rows + "</ul><p>Observed mode: " +
            e(report["observed_file_mode"]) + "</p><small>Reflection correctness requires instructor review.</small></section>")

def page(token, result=""):
    return """<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Cloudx-CTF | Lab Console</title><style>
*{box-sizing:border-box}body{margin:0;background:#10151d;color:#e5eaf2;font:16px system-ui;line-height:1.55}main{max-width:850px;margin:40px auto;padding:20px}header{color:#8fc5fc;font-size:13px;letter-spacing:2px}h1{font-size:32px;margin:10px 0}section,details{background:#1b2430;border:1px solid #354354;border-radius:12px;padding:18px;margin:14px 0}summary{cursor:pointer;font-weight:600}button{background:#2468a7;color:white;border:0;padding:12px 20px;border-radius:8px;font-size:16px;cursor:pointer}code{color:#9ce4bc}small{color:#adbacb}.notice{color:#eac980}</style>
<main><header>CLOUDX-CTF / GUIDED TRAINING</header><h1>01 — Exposed Backup</h1>
<p>Beginner · Linux security · 100 points</p><p class="notice">Local instructor console. The lab is operated through SSH; this page does not grant access or submit scores to CTFd.</p>
<section><h2>Mission</h2><p>Investigate a backup file that may expose simulated sensitive data. Restrict access to its legitimate owner without deleting it, and write a reflection explaining your fix and verification.</p>
<ol><li>In your existing SSH terminal, enter the learner shell with instructor supervision.</li><li>Inspect the files in your home directory and identify the weakness.</li><li>Remediate permissions and write at least 40 characters in <code>~/reflection.txt</code>.</li><li>Return to this console and grade the machine state.</li></ol></section>
<details><summary>Hint 1 — Where should I look?</summary><p>Inspect the learner home directory for backups.</p></details>
<details><summary>Hint 2 — Which commands help?</summary><p><code>ls -l</code> reveals permissions. Consider how <code>chmod</code> can remove group and other access.</p></details>
<details><summary>Full solution (reveals the exercise)</summary><p>Inspect <code>legacy-backups/app.conf.bak</code>, change its mode to <code>600</code>, then write a reflection describing the exposure, repair and how to verify that the owner can still read it while an unrelated user cannot.</p></details>
<form method="post" action="/grade"><input type="hidden" name="csrf" value="""" + token + """"><button>Grade Me</button></form>""" + result + """<p><small>Retry after fixing any failed criteria. Reset only in the instructor SSH shell with <code>sudo cloudx-reset</code>. The EC2 expiration timer continues running.</small></p></main></html>"""

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--host", required=True, type=ipaddress.IPv4Address)
    p.add_argument("--key", required=True, type=Path)
    p.add_argument("--port", type=int, default=8765)
    args = p.parse_args()
    key = args.key.expanduser().resolve()
    if not key.is_file():
        p.error("Private key file not found.")
    token = secrets.token_urlsafe(32)
    origin = "127.0.0.1:" + str(args.port)

    class Handler(BaseHTTPRequestHandler):
        def show(self, result="", status=200):
            body = page(token, result).encode()
            self.send_response(status)
            self.send_header("Content-Type", "text/html; charset=utf-8")
            self.send_header("Content-Length", str(len(body)))
            self.send_header("Cache-Control", "no-store")
            self.send_header("X-Frame-Options", "DENY")
            self.send_header("Content-Security-Policy", "default-src 'none'; style-src 'unsafe-inline'; form-action 'self'; frame-ancestors 'none'")
            self.end_headers()
            self.wfile.write(body)
        def valid_host(self):
            return self.headers.get("Host") == origin
        def do_GET(self):
            if not self.valid_host() or self.path != "/":
                self.send_error(404)
                return
            self.show()
        def do_POST(self):
            if not self.valid_host() or self.path != "/grade":
                self.send_error(404)
                return
            try:
                size = int(self.headers.get("Content-Length", "0"))
                if not 0 < size <= 1024:
                    raise ValueError()
                data = parse_qs(self.rfile.read(size).decode())
                if not hmac.compare_digest(data.get("csrf", [""])[0], token):
                    self.send_error(403)
                    return
            except (ValueError, UnicodeError):
                self.send_error(400)
                return
            try:
                self.show(render_report(grade(key, args.host)))
            except (OSError, subprocess.SubprocessError, ValueError, KeyError, TypeError):
                self.show("<section><h2>Could not grade</h2><p>Check that the assigned instance is running, SSH works from this computer, the host key is trusted, and the instructor grader is installed.</p></section>", 502)
    print("Open http://" + origin + " in your browser. Ctrl+C stops the local console.")
    with HTTPServer(("127.0.0.1", args.port), Handler) as server:
        try:
            server.serve_forever()
        except KeyboardInterrupt:
            pass

if __name__ == "__main__":
    main()
