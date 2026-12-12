#!/usr/bin/env python3
"""Create hidden Cloudx-CTF pilot challenges through the CTFd API.
Run on the CTFd hosting guest or another authorized instructor system. No credentials are stored in the repo.
"""
import argparse
import getpass
import json
from pathlib import Path
import re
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

def apply_challenge_prerequisites(challenge, item, challenge_ids_by_name):
    """Resolve named challenge dependencies to CTFd challenge IDs."""
    names = item.get("prerequisites", [])
    if not names:
        return
    missing = [name for name in names if name not in challenge_ids_by_name]
    if missing:
        raise ValueError("Missing prerequisite challenge(s): " + ", ".join(missing))
    challenge["requirements"] = {
        "prerequisites": [challenge_ids_by_name[name] for name in names]
    }


def create_ordered_hints(base, token, challenge_id, hints, solution):
    """Create two sequential hints and a solution that requires both hints."""
    if len(hints) < 2 or not solution:
        raise ValueError("Each challenge needs at least two hints and a full solution")

    first = api(base, token, "POST", "/hints", {
        "challenge_id": challenge_id,
        "title": "Hint 1 (5 points)",
        "content": hints[0],
        "cost": 5,
        "type": "standard",
    })
    second = api(base, token, "POST", "/hints", {
        "challenge_id": challenge_id,
        "title": "Hint 2 (10 points)",
        "content": "\n\n".join(hints[1:]),
        "cost": 10,
        "type": "standard",
        "requirements": {"prerequisites": [first["id"]]},
    })
    api(base, token, "POST", "/hints", {
        "challenge_id": challenge_id,
        "title": "Full solution (20 points)",
        "content": "Full solution:\n\n" + solution,
        "cost": 20,
        "type": "standard",
        "requirements": {"prerequisites": [first["id"], second["id"]]},
    })


def practice_flags(entries):
    """Validate the whole import before making changes to CTFd."""
    path = Path(__file__).with_name("completion-flags.json")
    rows = json.loads(path.read_text(encoding="utf-8"))
    flags = {row["challenge"]: row["flag"] for row in rows}
    if (len(rows) != 25 or set(flags) != {f"{i:02d}" for i in range(1, 26)}
            or len(set(flags.values())) != len(rows) or
            not all(re.fullmatch(r"CLOUDX[{][a-z]+-[a-z]+[}]", v) for v in flags.values())):
        raise ValueError("Invalid or duplicate practice flags. Check completion-flags.json.")
    mapping = {}
    for item in entries:
        key, sep, title = item["name"].partition(" - ")
        if not sep or not title or key not in flags or key in mapping:
            raise ValueError("Missing, invalid or duplicate challenge number")
        mapping[key] = flags[key]
    return mapping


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
    flags = practice_flags(entries)
    token = getpass.getpass("CTFd administrator API token (not stored): ").strip()
    if not token:
        parser.error("Administrator token required.")
    existing = api(base, token, "GET", "/challenges")
    challenge_ids_by_name = {c["name"]: c["id"] for c in existing if c.get("name") and c.get("id")}
    existing_by_number = {name.partition(" - ")[0] for name in challenge_ids_by_name}
    for item in entries:
        number = item["name"].partition(" - ")[0]
        if number in existing_by_number:
            print("Already exists; skipped:", item["name"], "(review it in Admin Panel before publishing)")
            continue
        challenge = {k: item[k] for k in ("name", "category", "description", "value")}
        challenge.update(type="standard", state="hidden")
        apply_challenge_prerequisites(challenge, item, challenge_ids_by_name)
        created = api(base, token, "POST", "/challenges", challenge)
        cid = created["id"]
        challenge_ids_by_name[item["name"]] = cid
        code = flags[number]
        api(base, token, "POST", "/flags", {"challenge_id": cid, "type": "static", "content": code, "data": ""})
        create_ordered_hints(base, token, cid, item["hints"], item["solution"])
        print("Created hidden challenge:", item["name"], "(ID", str(cid) + ")")
        print("Review the description, hints and flag in Admin Panel; publish only for supervised pilot use.")
    print("Done. These are public practice flags. Existing entries were left untouched.")

if __name__ == "__main__":
    main()
