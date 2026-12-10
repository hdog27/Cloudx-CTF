#!/usr/bin/env python3
"""Create hidden Cloudx-CTF pilot challenges through the CTFd API.
Run on the CTFd hosting guest or another authorized instructor system. No credentials are stored in the repo.
"""
import argparse
import getpass
import json
from pathlib import Path
import secrets
from urllib.request import Request, urlopen
from urllib.parse import urlsplit
from urllib.error import HTTPError

def api(base, token, method, path, payload=None):
    request = Request(base + "/api/v1" + path,
                      data=json.dumps(payload).encode() if payload is not None else None,
                      headers={"Authorization": "Token " + token, "Content-Type": "application/json"},
                      method=method)
    try:
        with urlopen(request, timeout=20) as response:
            result = json.load(response)
    except HTTPError as exc:
        # Do not print response bodies; they may contain credentials.
        raise RuntimeError(f"CTFd API {method} {path}: HTTP {exc.code}") from exc
    if not result.get("success"):
        raise RuntimeError(f"CTFd API rejected {method} {path}")
    return result["data"]

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--url", default="https://ctf.hmax.space")
    parser.add_argument("--manifest", type=Path, default=Path(__file__).with_name("challenges.json"), help="Challenge JSON manifest; additions are created hidden.")
    args = parser.parse_args()
    base = args.url.rstrip("/")
    parsed = urlsplit(base)
    if parsed.scheme != "https" or not parsed.netloc or parsed.username or parsed.password or parsed.query or parsed.fragment or parsed.path:
        parser.error("Use the HTTPS origin of your own CTFd site, without a path or credentials.")
    entries = json.loads(args.manifest.read_text(encoding="utf-8"))
    token = getpass.getpass("CTFd administrator API token (not stored): ").strip()
    if not token:
        parser.error("Administrator token required.")
    existing = api(base, token, "GET", "/challenges")
    for item in entries:
        if any(c.get("name") == item["name"] for c in existing):
            print("Already exists; skipped:", item["name"], "(review it in Admin Panel before publishing)")
            continue
        challenge = {k: item[k] for k in ("name", "category", "description", "value")}
        challenge.update(type="standard", state="hidden")
        created = api(base, token, "POST", "/challenges", challenge)
        cid = created["id"]
        # Independent randomly generated instructor-only code, never the planted discovery flag.
        code = "CLOUDX{" + secrets.token_hex(24) + "}"
        api(base, token, "POST", "/flags", {"challenge_id": cid, "type": "static", "content": code, "data": ""})
        hints = item["hints"]
        if len(hints) < 2 or not item.get("solution"):
            raise ValueError("Each challenge needs two hints and a solution")
        for hint, cost in [(hints[0], 5), ("\n\n".join(hints[1:]), 10), ("Full solution:\n\n" + item["solution"], 20)]:
            api(base, token, "POST", "/hints", {"challenge_id": cid, "content": hint, "cost": cost, "type": "standard"})
        print("Created hidden challenge:", item["name"], "(ID", str(cid) + ")")
        print("Review the description, hints and flag in Admin Panel; publish only for supervised pilot use.")
    print("Done. Codes are visible to administrators in CTFd, not printed here.")

if __name__ == "__main__":
    main()
