#!/bin/bash
set -euo pipefail
install -d -m 0755 /opt/cloudx
cat > /opt/cloudx/topics.txt <<'TOPICS'
01|Exposed backup|A repair must keep legitimate access working while blocking other users.|Inspect the file with ls -l ~/legacy-backups/app.conf.bak. Which columns describe other users?
02|AWS lab review|A working instance can still have unnecessary access or cost.|Ask to see your stack's Resources tab. Compare the attached group with the lab access requirement.
03|Least privilege and backups|Independent checks verify the training group and storage controls together.|With your instructor, locate both training outputs. Leave the instance group alone. Use the authorized browser grader.
04|Private workspace|A directory controls traversal. The file controls who can read its contents.|Create the practice directory. Compare ls -ld on the directory with ls -l on notes.txt.
05|Integrity baseline|A checksum only detects a change if the original baseline survives.|Save the initial hash before editing. Keep the original checksums.txt for comparison.
06|Protected restore|A protected backup must restore the original bytes, not just a familiar filename.|Start with sample text in app.conf. Make a protected backup and save a separate baseline before editing.
07|Linux log triage|A login failure records a rejected attempt. It alone cannot establish a breach.|Read ~/cloudx-practice-07/auth.log. Which lines match both the event and the assigned account?
08|Least privilege file review|An access test must check what a second user can and cannot read.|Compare directory traversal with the modes of public.txt and private.txt.
09|Metadata security|Metadata access rules protect the boundary between applications and instance services.|Read the metadata setting in the EC2 details with your instructor. Avoid querying credentials.
10|Encrypted storage|Encryption and deletion answer separate questions about stored data.|Inspect the assigned root volume. Record its encryption, capacity and retention behavior.
11|Network boundaries|A route provides a path. Access controls decide which traffic may use it.|Draw one connection from the instructor to the lab. Label the route and the inbound rule separately.
12|Expiration and cleanup|A compute timer can leave networking and storage resources behind.|Compare the expiration timer with the stack resource list. Make a cleanup checklist without deleting anything.
13|Session cost|An estimate depends on rates, runtime and exclusions. Billing may arrive later.|Read the cost worksheet. Convert minutes to hours and account for the volume and public address.
14|S3 public access|A missing layer of protection may allow a future configuration change to expose data.|Inspect the assigned bucket's public access panel. List every protection without changing it.
15|Backup recovery|Protecting stored bytes and recovering older copies solve different problems.|Compare bucket encryption, ownership and versioning. Which control affects retained copies?
16|Configuration drift|Drift is a difference from a baseline. Review the reason before reverting it.|Complete 03 first. Compare the training resources with the original template, without deploying changes.
17|IAM policy review|A narrow action can still affect too many resources.|Compare the two fictional policies against a user who only needs to read reports.
18|Security findings triage|A confirmed exposure deserves different treatment from a hypothetical path.|Rank the fictional findings by current exposure. Try cloudx-case for a related handoff drill.
19|Supervised assessment debrief|Incomplete evidence limits the conclusions you can draw from a review.|Discuss the instructor's assigned evidence. Distinguish observations from gaps. Never enter credentials here.
20|Incident handover|An accurate handoff distinguishes what happened from what evidence cannot establish.|Run cloudx-case. Write down one confirmed fact, one unknown and one follow-up for the next shift.
21|SSH practice file|Reviewing a copy lets you reason about access policy without changing a live service.|Work only on ~/cloudx-practice-21/sshd_config. Compare each line with the mission.
22|Sensitive file inventory|Read permissions determine exposure even if filenames look harmless.|Inspect /opt/cloudx/fixtures/22 with ls -l. Record only the requested basenames.
23|Log evidence extraction|Preserving original lines keeps timestamps and event order available for review.|Compare grep output with /opt/cloudx/fixtures/23/events.log. Preserve matching lines in order.
24|File integrity verification|A trusted manifest identifies which file changed, without explaining who changed it.|Check trusted.sha256 from /opt/cloudx/fixtures/24. Record the changed basename in your workspace.
25|Secure evidence archive|An archive should preserve its evidence and limit who can open the copy.|Check the source names in /opt/cloudx/fixtures/25 and inspect archive contents with tar -tzf.
TOPICS
install -d -m 0700 /var/lib/cloudx-flags
cat > /var/lib/cloudx-flags/answers.txt <<'FLAGS'
01 CLOUDX{blue-otter}
02 CLOUDX{grey-panda}
03 CLOUDX{red-fox}
04 CLOUDX{green-gecko}
05 CLOUDX{silver-wolf}
06 CLOUDX{golden-lynx}
07 CLOUDX{purple-raven}
08 CLOUDX{white-tiger}
09 CLOUDX{black-bear}
10 CLOUDX{pink-flamingo}
11 CLOUDX{brown-bison}
12 CLOUDX{teal-turtle}
13 CLOUDX{amber-owl}
14 CLOUDX{violet-hare}
15 CLOUDX{indigo-seal}
16 CLOUDX{coral-crane}
17 CLOUDX{yellow-finch}
18 CLOUDX{navy-dolphin}
19 CLOUDX{ivory-eagle}
20 CLOUDX{crimson-koala}
21 CLOUDX{copper-badger}
22 CLOUDX{mint-hedgehog}
23 CLOUDX{plum-elk}
24 CLOUDX{azure-lynx}
25 CLOUDX{ruby-sparrow}
FLAGS
chmod 0600 /var/lib/cloudx-flags/answers.txt
install -d -m 0755 /opt/cloudx/fixtures/{22,23,24,25}
printf 'training=true\n' > /opt/cloudx/fixtures/22/app.conf
printf 'debug=false\n' > /opt/cloudx/fixtures/22/service.conf
printf 'private training\n' > /opt/cloudx/fixtures/22/private.conf
chmod 0644 /opt/cloudx/fixtures/22/{app,service}.conf
chmod 0600 /opt/cloudx/fixtures/22/private.conf
printf '09:00 ALLOWED demo\n09:01 DENIED demo\n09:02 ALLOWED learner\n09:03 DENIED demo\n' > /opt/cloudx/fixtures/23/events.log
printf 'baseline config\n' > /opt/cloudx/fixtures/24/settings.conf
printf 'stable training data\n' > /opt/cloudx/fixtures/24/data.txt
(cd /opt/cloudx/fixtures/24; sha256sum settings.conf data.txt > trusted.sha256)
printf 'changed config\n' > /opt/cloudx/fixtures/24/settings.conf
printf 'training evidence report\n' > /opt/cloudx/fixtures/25/report.txt
printf 'training event\n' > /opt/cloudx/fixtures/25/events.log
chmod 0644 /opt/cloudx/fixtures/{23,24,25}/*
install -d -m 0755 /var/lib/cloudx-progress
cat > /opt/cloudx/learning.py <<'LEARNING'
"""Local practice journal. Student-written records never authorize a grade."""
import hashlib
import json
import os
import re
import subprocess
import tempfile
from datetime import datetime, timezone
from pathlib import Path

VERSION = "1.0"
HOME = Path.home()
WORK = HOME / ".cloudx"
PROGRESS = Path("/var/lib/cloudx-progress")
LOCAL = "01 04 05 06 07 08 21 22 23 24 25".split()
TRACKS = {
    "linux": ("Linux fundamentals", "04 01 08 21 22 05 06"),
    "operations": ("Cloud operations", "02 09 10 11 13 12"),
    "security": ("Cloud security review", "17 14 15 03 16 19"),
    "incident": ("Incident response", "07 23 24 25 18 20"),
}
TOPICS = {}
for row in Path("/opt/cloudx/topics.txt").read_text().splitlines():
    num, title, why, first = row.split("|")
    TOPICS[num] = (title, why, first)
QUIZZES = sorted(set(TOPICS) - set(LOCAL) - {"03"})

def now():
    return datetime.now(timezone.utc).isoformat(timespec="seconds")

def atomic(path, data, mode=0o600):
    with tempfile.NamedTemporaryFile(mode="w", dir=path.parent, delete=False) as f:
        f.write(data)
        os.fchmod(f.fileno(), mode)
    os.replace(f.name, path)

def data(path):
    try:
        if not path.is_file() or path.stat().st_size > 131072:
            return {}
        obj = json.loads(path.read_text())
        return obj if isinstance(obj, dict) else {}
    except (ValueError, OSError, RecursionError):
        return {}

def journal():
    # Strict, small schema. Never copy shell input or free-form text to reports.
    raw = data(WORK / "practice.json")
    saved = raw.get("prior", [])
    prior = sorted(n for n in LOCAL + QUIZZES if isinstance(saved, list) and n in saved)
    events = raw.get("events")
    valid = []
    for e in events[-256:] if isinstance(events, list) else ():
        if not isinstance(e, dict):
            continue
        n, kind, stamp, ok = (e.get(k) for k in ("id", "kind", "utc", "pass"))
        choices = {"preview": LOCAL, "quiz": QUIZZES, "case": ["20"]}
        if (isinstance(kind, str) and n in choices.get(kind, []) and type(ok) is bool
                and isinstance(stamp, str) and re.fullmatch(r"[0-9T:+-]{25}", stamp)):
            valid.append({"id": n, "kind": kind, "utc": stamp, "pass": ok})
    return {"version": VERSION, "prior": prior, "events": valid}

def save(j):
    WORK.mkdir(mode=0o700, exist_ok=True)
    atomic(WORK / "practice.json", json.dumps(j))

def record(n, kind, passed):
    j = journal()
    j["events"].append({"id": n, "kind": kind, "utc": now(), "pass": passed})
    j["events"] = j["events"][-256:]
    try:
        save(j)
    except OSError:
        print("Practice log unavailable. Your lab checks are independent of this log.")

def history(j, n, kind):
    return [e["pass"] for e in j["events"] if e["id"] == n and e["kind"] == kind]

def preview(n):
    """Learner-side diagnostic only. The privileged grader checks access independently."""
    try:
        result = subprocess.run(["/usr/local/bin/cloudx-local-check", n, "--explain"],
                                capture_output=True, text=True, timeout=3)
        if result.returncode in (0, 1) and result.stdout.strip():
            return result.returncode == 0, result.stdout.strip()
    except (OSError, subprocess.SubprocessError):
        pass
    return None, "Preview unavailable. Check cloudx-progress or ask your instructor."

def summary():
    j = journal()
    observed = data(PROGRESS / "observations.json")
    graded = sorted(n for n in LOCAL if observed.get("latest", {}).get(n) == 100)
    quiz = sorted(n for n in QUIZZES if any(history(j, n, "quiz")))
    return {**j, "observations": observed.get("changes", []), "current_local": graded,
            "knowledge": quiz, "scope": "Lab practice only. Excludes CTFd scores and AWS grader 03."}

def bookmark(ids):
    if not ids:
        return ""
    body = "".join(sorted(set(ids)))
    return "CX1-" + body + "-" + hashlib.sha256(body.encode()).hexdigest()[:6]

def resume(code):
    parts = code.split("-")
    if len(parts) == 3 and re.fullmatch(r"(?:[0-9]{2}){1,24}", parts[1]):
        ids = re.findall(r"..", parts[1])
        if bookmark(ids) == code and all(n in LOCAL + QUIZZES for n in ids):
            j = journal()
            j["prior"] = sorted(set(j["prior"] + ids))
            save(j)
            print("Prior practice marked for planning only. No flags or points imported.")
            return
    raise SystemExit("Use the complete CX1 bookmark printed by cloudx-review.")

def route(n):
    return "local" if n in LOCAL else "AWS grader" if n == "03" else "quiz"

def completed(report):
    return set(report["current_local"] + report["knowledge"])

def paths(track):
    report = summary()
    passed = completed(report)
    if track and track not in TRACKS:
        raise SystemExit("Choose linux, operations, security or incident.")
    print("CLOUDX  /  Practice paths     + passed here   ~ prior   - open   ? external")
    for key, (label, ids) in TRACKS.items():
        if track and track != key:
            continue
        print("\n" + label + "  /  " + key)
        for n in ids.split():
            mark = "+" if n in passed else "~" if n in report["prior"] else "?" if n == "03" else "-"
            print(f" {mark} {n}  {TOPICS[n][0]:<33} {route(n)}")
    print("\nStart with cloudx-start NN. For 16, finish 03 first. 19 is supervised.")
    print("Follow the instructor's assignment. Only CTFd records submitted points.")

def review(fmt):
    r = summary()
    if fmt == "--json":
        print(json.dumps(r, indent=2))
        return
    if fmt:
        raise SystemExit("Usage: cloudx-review [--json]")
    print("CLOUDX  /  Session review     " + now())
    print(r["scope"])
    done = completed(r)
    prior = set(r["prior"])
    print(f"Local checks {len(r['current_local'])}/11   Knowledge {len(r['knowledge'])}/13")
    if prior:
        print("Prior practice (self-reported): " + " ".join(sorted(prior)))
    active = os.getenv("CLOUDX_CHALLENGE", "01")
    retry = []
    for n in TOPICS:
        marks = [e["score"] for e in r["observations"] if e["id"] == n]
        attempts = history(r, n, "quiz" if n in QUIZZES else "preview")
        if not marks and not attempts:
            continue
        bits = []
        if marks:
            states = [str(v) + "/100" if n == "01" else ("pass" if v else "open") for v in marks]
            bits.append("observed " + " -> ".join(states[-4:]))
        if attempts:
            bits.append(("quiz" if n in QUIZZES else "preview") +
                        f"  {sum(attempts)} passed / {len(attempts)} checks")
            if not attempts[-1] and n not in done:
                retry.append(n)
        print(f" {n}  {TOPICS[n][0]}   " + "   ".join(bits))
    case = history(r, "20", "case")
    if case:
        print(f" Incident drill   {sum(case)}/{len(case)} complete  (unscored)")
    print("Timer observations are state changes. They do not count as attempts.")
    order = next((ids.split() for _, ids in TRACKS.values() if active in ids.split()), LOCAL)
    todo = retry or [n for n in order if n not in done | prior and n not in ("03", "16", "19")]
    if todo:
        n = active if active in todo and (retry or active in order) else todo[0]
        print(f"Next: cloudx-start {n}  /  {TOPICS[n][0]}")
        print(TOPICS[n][1])
    else:
        print("Check cloudx-path for a new track or ask your instructor about 03.")
    code = bookmark(prior | done)
    if code:
        print("Copy for the next lab (planning only): cloudx-resume " + code)
    print("Save this review before expiration. Submit earned flags on CTFd.")
LEARNING
chmod 0644 /opt/cloudx/learning.py
cat > /usr/local/bin/cloudx-local-check <<'LOCAL_CHECK'
#!/usr/bin/python3 -I
"""Run as learner. Return the first unmet objective without echoing file contents."""
import hashlib
import io
import os
import stat
import sys
import tarfile
from pathlib import Path
FIX = Path("/opt/cloudx/fixtures")
LIMIT = 1048576

def mode(p):
    return stat.S_IMODE(p.lstat().st_mode)

def read(p):
    if not stat.S_ISREG(p.lstat().st_mode) or p.stat().st_size > LIMIT:
        raise ValueError
    with open(p, "rb", opener=lambda path, flags: os.open(path, flags | os.O_NOFOLLOW | os.O_NONBLOCK)) as f:
        data = f.read(min(os.fstat(f.fileno()).st_size, LIMIT) + 1)
    if len(data) > LIMIT:
        raise ValueError
    return data

def manifest(p, name):
    parts = read(p).decode().strip().split()
    if len(parts) != 2 or parts[1].lstrip("*").removeprefix("./") != name:
        raise ValueError
    if len(parts[0]) != 64 or any(c not in "0123456789abcdef" for c in parts[0].lower()):
        raise ValueError
    return parts[0].lower()

def archive_ok(p):
    names = {"report.txt", "events.log"}
    with tarfile.open(fileobj=io.BytesIO(read(p)), mode="r:gz") as archive:
        for member in archive:
            name = member.name.removeprefix("./")
            if name not in names or not member.isfile() or member.size > LIMIT:
                return False
            if archive.extractfile(member).read() != read(FIX / "25" / name):
                return False
            names.remove(name)
    return not names

def unmet(n, home):
    p = home / ("cloudx-practice-" + n)
    if n == "01":
        b = home / "legacy-backups/app.conf.bak"
        if b.is_symlink() or not b.is_file():
            return "The practice backup is missing or linked. Ask your instructor to check the lab."
        if mode(b) & 0o077:
            return "Check group and other access with ls -l ~/legacy-backups/app.conf.bak."
        if not os.access(b, os.R_OK) or not mode(b) & 0o400:
            return "Others are blocked. Check that the owner can still read the backup."
        f = home / "reflection.txt"
        if not f.is_file():
            return "Explain the exposure, repair and verification in ~/reflection.txt (40+ characters)."
        length = len(read(f)[:4096].decode(errors="replace").strip())
        if length < 40:
            return f"Reflection: {length}/40 trimmed characters. Explain how to verify legitimate access."
    elif not p.is_dir() or p.is_symlink():
        return "Create your practice directory: mkdir -p ~/cloudx-practice-" + n
    elif n in ("04", "08"):
        if mode(p) != (0o700 if n == "04" else 0o755):
            return f"Check directory permissions with ls -ld ~/cloudx-practice-{n}. Compare with the mission."
        targets = [("notes.txt", 0o600)] if n == "04" else [("public.txt", 0o644), ("private.txt", 0o600)]
        for name, bits in targets:
            f = p / name
            if not f.is_file() or f.is_symlink():
                return "Create " + name + " with fake training text in your practice directory."
            if not read(f).strip():
                return "Add nonempty fake training text to " + name + "."
            if mode(f) != bits:
                return f"Inspect {name} with ls -l. Its mode is {mode(f):03o}. Check owner and other access."
    elif n in ("05", "06"):
        name = "document.txt" if n == "05" else "app.conf"
        source = p / name
        if not source.is_file() or not read(source).strip():
            return "Create " + name + " with some fake training text."
        if n == "06":
            backup = p / "app.conf.bak"
            if not backup.is_file() or backup.is_symlink() or backup.samefile(source):
                return "Make a separate backup copy named app.conf.bak."
            if mode(backup) != 0o600:
                return "Check who can read app.conf.bak. Restrict access to its owner."
        h = p / ("checksums.txt" if n == "05" else "original.sha256")
        if not h.is_file():
            return f"Save the original checksum for {name} to {h.name} before making changes."
        expected = manifest(h, name)
        digest = hashlib.sha256(read(source)).hexdigest()
        if n == "05" and digest == expected:
            return "The baseline still matches. Preserve checksums.txt and make the requested edit."
        if n == "06":
            if hashlib.sha256(read(backup)).hexdigest() != expected:
                return "The backup differs from the baseline. Check the original copy and manifest."
            if digest != expected:
                return "The backup matches. Restore the working file, then compare it to the baseline."
    elif n == "07":
        if not (p/"failures.txt").is_file():
            return "Filter auth.log for the specified failure events and save matching lines in failures.txt."
        if read(p/"failures.txt").splitlines() != [
            b"09:01 login failure demo", b"09:02 login failure demo", b"09:04 login failure demo"
        ]:
            return "Check the account, event type and original order in failures.txt."
        if not (p/"count.txt").is_file() or read(p/"count.txt").strip() != b"3":
            return "The evidence lines match. Save just their number in count.txt."
    elif n == "21":
        f = p / "sshd_config"
        if not f.is_file():
            return "Create sshd_config inside ~/cloudx-practice-21 with an editor. Leave the live service alone."
        lines = [s.partition("#")[0].lower().split() for s in read(f).decode().splitlines()]
        if sorted(line for line in lines if line) != [["passwordauthentication", "no"], ["permitrootlogin", "no"]]:
            return "Check the two practice directives and values. Use one per line without duplicates."
        if mode(f) != 0o600:
            return f"Both directives match. File mode is {mode(f):03o}. Check the owner-only requirement."
    elif n == "22":
        if not (p/"inventory.txt").is_file():
            return "Inspect /opt/cloudx/fixtures/22. Create inventory.txt in your workspace."
        if sorted(read(p/"inventory.txt").decode().splitlines()) != ["app.conf", "service.conf"]:
            return "Review the other-read bit. Include each matching basename once, without directories."
    elif n == "23":
        if not (p/"denied.log").is_file():
            return "Filter /opt/cloudx/fixtures/23/events.log and save the matching lines to denied.log."
        expected = [l for l in read(FIX/"23/events.log").splitlines() if b" DENIED " in l]
        if read(p/"denied.log").splitlines() != expected:
            return "Check for missing or extra lines, line numbers and changes in order."
    elif n == "24":
        if not (p/"changed.txt").is_file():
            return "Check the manifest in /opt/cloudx/fixtures/24. Save the changed basename in changed.txt."
        if read(p/"changed.txt").strip() != b"settings.conf":
            return "Include only the failed basename, without paths or status labels."
    elif n == "25":
        f = p / "evidence.tar.gz"
        if not f.is_file():
            return "Create evidence.tar.gz in your workspace from the two assigned source files."
        if mode(f) != 0o600:
            return "Check archive permissions. The copy must be private."
        if not archive_ok(f):
            return "Inspect the archive with tar -tzf. Check names, contents and extra directories."
    else:
        return "Use cloudx-path to find the right assessment."
    return ""

def diagnostic(n, home):
    try:
        return unmet(n, home)
    except (OSError, ValueError, EOFError, tarfile.TarError):
        return "Check the file type, format and permissions. Use small regular files in the practice folder."

def check(n, home):
    return not diagnostic(n, home)

if __name__ == "__main__":
    import resource
    # Count growth above Python's existing mappings (including shared libraries).
    mapped = int(Path("/proc/self/statm").read_text().split()[0]) * os.sysconf("SC_PAGE_SIZE")
    cap = mapped + 128 * LIMIT
    soft, hard = resource.getrlimit(resource.RLIMIT_AS)
    cap = min(v for v in (cap, soft, hard) if v != resource.RLIM_INFINITY)
    resource.setrlimit(resource.RLIMIT_AS, (cap, cap))
    try:
        msg = diagnostic(sys.argv[1], Path.home())
    except MemoryError:
        sys.exit(2)
    if "--explain" in sys.argv:
        print(msg or "Preview passed. Wait for the independent check in cloudx-progress " + sys.argv[1] + ".")
    sys.exit(1 if msg else 0)
LOCAL_CHECK
chmod 0755 /usr/local/bin/cloudx-local-check
cat > /usr/local/bin/cloudx-coach <<'COACH'
#!/usr/bin/python3 -I
"""Entry points share one catalog. No network calls or command logging."""
import os
import sys
import time
from pathlib import Path
sys.path.insert(0, "/opt/cloudx")
import learning as lib

def welcome():
    color = sys.stdout.isatty() and os.getenv("TERM") != "dumb" and "NO_COLOR" not in os.environ
    brand = "   ☁   C L O U D X    /    C T F      •      learner lab"
    print(("\033[1;36m" + brand + "\033[0m") if color else brand)
    print("   First lab?  cloudx-start 04     Browse tracks  cloudx-path")
    print("   Show help   cloudx-help         Check results  cloudx-progress")
    print("   Work only in your assigned lab. Submit earned flags on CTFd.")

def help_page():
    welcome()
    print("""
  SELECT    cloudx-start 21       Pin guidance for a challenge
            cloudx-start auto     Resume detection from practice paths
            cloudx-mode beginner  Or intermediate, advanced, adaptive
  LEARN     cloudx-coach [NN]     Repeat a hint without switching
            cloudx-why [NN]       Explain the security objective
            cloudx-try [NN]       Preview local work without awarding a flag
            cloudx-case           Try a fictional incident handoff
  COMPLETE  cloudx-progress [NN]  See the latest scheduled Linux checks
            cloudx-check NN       Knowledge check for 02 and 09–20
            03 uses the AWS grader with your instructor
  REVIEW    cloudx-review         Summary and optional practice bookmark
            cloudx-review --json  Flag-free export to standard output
            cloudx-resume CODE    Carry practice markers to another lab
  Browser   https://ctf.hmax.space/challenges   •   Coach costs no points""")

def progress(n):
    path = lib.PROGRESS / "latest.txt"
    try:
        lines = path.read_text().splitlines()
        age = max(0, int(time.time() - path.stat().st_mtime))
    except OSError:
        print("Assessment pending. If this persists, ask your instructor to check cloudx-status.")
        return
    if age > 90:
        print("Results are stale. Ask your instructor to check cloudx-status.")
        return
    if n and n not in lib.LOCAL:
        print(f"Use cloudx-check {n}." if n in lib.QUIZZES else "Use the AWS grader with your instructor.")
        return
    print(f"CLOUDX  /  Linux assessment   •   snapshot {age}s ago")
    for line in lines:
        if n and not line.startswith(n):
            continue
        if " flag: " in line and lib.preview(line[:2])[0] is not True:
            print(line[:2] + ": work changed or unreadable. Recheck before submitting.")
        else:
            print(line)
    print("After an edit, wait for the next refresh. Submit earned flags on CTFd.")

def advise(n, automatic):
    title, why, first = lib.TOPICS[n]
    mode = os.getenv("CLOUDX_MODE", "adaptive")
    detailed = mode == "beginner"
    if automatic and mode == "advanced":
        return
    j = lib.journal()
    tries = lib.history(j, n, "quiz" if n in lib.QUIZZES else "preview")
    if mode == "adaptive":
        mode = "beginner" if (not tries and n not in j["prior"]) or (tries and not tries[-1]) else "intermediate"
    if n in lib.LOCAL:
        ok, tip = lib.preview(n)
        if ok and lib.data(lib.PROGRESS / "observations.json").get("latest", {}).get(n) == 100:
            tip = f"Last assessment passed. Use cloudx-progress {n} for your flag."
        if mode == "beginner" and ok is False and (detailed or not automatic or tries and not tries[-1]):
            tip += "\n   " + why
    elif n == "03":
        tip = first
    elif tries and tries[-1]:
        tip = f"Knowledge check passed. Submit the flag on CTFd. Run cloudx-check {n} to repeat."
    else:
        tip = first + f" Then run cloudx-check {n}."
        if tries or detailed or mode == "beginner" and not automatic:
            tip += "\n   " + why
    print(f"💡 Cloudx Coach {n} · {title}\n   {tip}")

def incident():
    print("""CLOUDX  /  Shift handoff     Fictional case • no AWS access • unscored
  09:12  A review confirms public reads were allowed on a backup.
  09:16  The owner blocks public reads. A second review confirms the change.
  09:20  Data access logs for the exposure window are incomplete.
  09:25  Your shift ends. Decide what to tell the next analyst.""")
    rounds = [
        ("What is confirmed?", "1 Data theft    2 Exposure and containment    3 No access occurred",
         "2", "The two reviews establish the setting and the repair."),
        ("What is still unknown?", "1 Whether anyone read a file    2 Whether a review took place",
         "1", "A gap in logging cannot establish whether data was read."),
        ("What do you hand over?", "1 Close with no impact    2 Delete records    3 Preserve evidence and assign follow-up",
         "3", "Document the timeline, preserve available records and name the next owner."),
    ]
    hits = 0
    for i, (prompt, choices, correct, explanation) in enumerate(rounds):
        print("\n" + prompt + "\n" + choices)
        while True:
            answer = input("> ").strip()
            if len(answer) == 1 and answer in ("12" if i == 1 else "123"):
                break
            print("Choose a displayed number.")
        ok = answer == correct
        hits += ok
        print(("Correct. " if ok else "Review. ") + explanation)
    lib.record("20", "case", hits == len(rounds))
    print(f"\n{hits}/3 decisions. Write your handover for 20. The separate knowledge check is cloudx-check 20.")

def main():
    action = Path(sys.argv[0]).name
    args = sys.argv[1:]
    auto = action == "cloudx-coach" and args[:1] == ["--prompt"]
    if auto:
        args = args[1:]
    if len(args) > 1:
        sys.exit("Use cloudx-help for examples.")
    arg = args[0] if args else ""
    if action == "cloudx-welcome":
        return welcome()
    if action == "cloudx-help":
        return help_page()
    if action == "cloudx-path":
        return lib.paths(arg)
    if action == "cloudx-case":
        return incident()
    if action == "cloudx-review":
        return lib.review(arg)
    if action == "cloudx-resume":
        return lib.resume(arg)
    n = (arg or os.getenv("CLOUDX_CHALLENGE", "01")).zfill(2)
    if n not in lib.TOPICS:
        sys.exit("Choose a challenge from 01 to 25.")
    if action == "cloudx-progress":
        return progress(n if arg else "")
    if action == "cloudx-why":
        title, why, first = lib.TOPICS[n]
        print(f"{n} · {title}\n{why}\n{first}")
    elif action == "cloudx-try":
        if n not in lib.LOCAL:
            sys.exit(f"Use cloudx-check {n}." if n in lib.QUIZZES else "Use the AWS grader with your instructor.")
        ok, tip = lib.preview(n)
        if ok is not None:
            lib.record(n, "preview", ok)
        print(f"Preview {n} · {tip}")
    else:
        advise(n, auto)

if __name__ == "__main__":
    try:
        main()
    except (KeyboardInterrupt, EOFError):
        sys.exit("\nPractice paused.")
    except OSError:
        sys.exit("Cannot access lab files. Check permissions or ask your instructor.")
COACH
chmod 0755 /usr/local/bin/cloudx-coach
for cmd in progress why help path review resume case try welcome; do
  ln -sfn cloudx-coach "/usr/local/bin/cloudx-$cmd"
done
cat > /usr/local/bin/cloudx-auto-grade <<'AUTO'
#!/usr/bin/python3 -I
"""Only the scheduled checks publish Linux completion flags."""
import json
import subprocess
import sys
from pathlib import Path
sys.path.insert(0, "/opt/cloudx")
import learning as lib

def run_as(user, *args):
    return subprocess.run(["runuser", "-u", user, "--", *args],
                          stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
                          timeout=4).returncode

def grade(n):
    if n == "01":
        subprocess.run(["/usr/local/bin/cloudx-grade"], stdout=subprocess.DEVNULL,
                       check=True, timeout=20)
        report = json.loads(Path("/var/lib/cloudx-ctf/reports/latest-report.json").read_text())
        return report["score"], report["feedback"]
    ok = run_as("learner", "/usr/local/bin/cloudx-local-check", n)
    if ok not in (0, 1):
        raise ValueError("Check unavailable")
    if ok == 0 and n == "08":
        base = "/home/learner/cloudx-practice-08/"
        if (run_as("observer", "test", "-r", base + "public.txt") != 0 or
                run_as("observer", "test", "-r", base + "private.txt") != 1):
            return 0, "Check traversal and actual access as a second user."
    return (100, "") if ok == 0 else (0, "open")

def observe(previous, latest, stamp):
    changes = previous.get("changes", [])
    for n, score in latest.items():
        before = previous.get("latest", {}).get(n)
        # Empty workspaces and identical timer ticks are not failed attempts.
        if score is None or before == score or (before is None and score == 0 and n != "01"):
            continue
        changes.append({"utc": stamp, "id": n, "score": score})
    return {"version": lib.VERSION, "latest": latest, "changes": changes[-256:]}

def main():
    flags = dict(line.split() for line in Path("/var/lib/cloudx-flags/answers.txt").read_text().splitlines())
    lines, values = [], {}
    for n in lib.LOCAL:
        try:
            score, detail = grade(n)
        except (OSError, ValueError, KeyError, subprocess.SubprocessError):
            score, detail = None, "assessment unavailable"
        values[n] = score
        if n == "01" and score is not None:
            lines.append(f"01: {score}/100 - {detail}")
        if score == 100:
            lines.append(n + " flag: " + flags[n])
        elif n != "01" or score is None:
            lines.append(n + ": " + detail)
    path = lib.PROGRESS / "observations.json"
    snapshot = observe(lib.data(path), values, lib.now())
    lib.atomic(path, json.dumps(snapshot), 0o644)
    lib.atomic(lib.PROGRESS / "latest.txt", "\n".join(lines) + "\n", 0o644)

if __name__ == "__main__":
    main()
AUTO
chmod 0700 /usr/local/bin/cloudx-auto-grade
cat > /usr/local/bin/cloudx-status <<'PREFLIGHT'
#!/bin/bash
# Instructor preflight: deliberately omit hostnames, addresses, credentials and flags.
set -u
bad=0
check() {
  local label="$1"; shift
  if "$@" >/dev/null 2>&1; then
    printf '  OK     %s\n' "$label"
  else
    printf '  CHECK  %s\n' "$label"; bad=1
  fi
}
echo "CLOUDX  /  Instructor preflight    $(date -u '+%FT%TZ')"
if (( EUID != 0 )); then echo "Run sudo cloudx-status as instructor."; exit 2; fi
check 'Cloud-init finished' cloud-init status
check 'Bootstrap marker' test -f /var/lib/cloudx-ctf/ready
check 'Coach catalog' runuser -u learner -- /usr/local/bin/cloudx-path
check 'Assessment timer' systemctl is-active --quiet cloudx-auto-grade.timer
check 'Expiration timer' systemctl is-active --quiet cloudx-expire.timer
check 'Fresh Linux report (under 90s)' /usr/bin/python3 -I -c '
import json, pathlib, time
p=pathlib.Path("/var/lib/cloudx-progress/observations.json")
scores=json.loads(p.read_text())["latest"]
assert len(scores)==11 and all(v is not None for v in scores.values())
assert time.time()-p.stat().st_mtime < 90'
if [[ -r /var/lib/cloudx-ctf/bootstrap-time && -f /var/lib/cloudx-ctf/ready ]]; then
  start=$(cat /var/lib/cloudx-ctf/bootstrap-time)
  end=$(stat -c %Y /var/lib/cloudx-ctf/ready)
  printf '  Bootstrap to marker: %s seconds (excludes stack creation)\n' "$((end-start))"
fi
systemctl list-timers --no-pager --no-legend cloudx-expire.timer cloudx-auto-grade.timer
echo "EC2 expiration leaves a stack. Delete your own Cloudx stack and verify cleanup."
exit "$bad"
PREFLIGHT
chmod 0755 /usr/local/bin/cloudx-status
cat > /etc/systemd/system/cloudx-auto-grade.service <<'SERVICE'
[Service]
Type=oneshot
ExecStart=/usr/local/bin/cloudx-auto-grade
TimeoutStartSec=90
SERVICE
chmod 0644 /etc/systemd/system/cloudx-auto-grade.service
cat > /etc/systemd/system/cloudx-auto-grade.timer <<'TIMER'
[Timer]
OnActiveSec=5s
OnUnitActiveSec=20s
AccuracySec=1s
[Install]
WantedBy=timers.target
TIMER
chmod 0644 /etc/systemd/system/cloudx-auto-grade.timer
cat >> /home/learner/.bashrc <<'BASH_COACH'
if [[ $- == *i* && -z ${CLOUDX_LOADED:-} ]]; then
  CLOUDX_LOADED=1
  export CLOUDX_CHALLENGE=01 CLOUDX_MODE=adaptive
  CLOUDX_AUTO=1
  CLOUDX_PREVIOUS_GUIDANCE=
  CLOUDX_TOOL=
  CLOUDX_PATH_ID=
  cloudx-start() {
    if [[ $1 == auto ]]; then
      CLOUDX_AUTO=1
      CLOUDX_PATH_ID=
      echo "Automatic selection on. Enter a practice folder or use a recognized path."
    elif [[ $1 =~ ^(0[1-9]|1[0-9]|2[0-5])$ ]]; then
      CLOUDX_AUTO=0
      export CLOUDX_CHALLENGE="$1"
    else
      echo 'Usage: cloudx-start auto or 01 through 25'
      return 2
    fi
    CLOUDX_PREVIOUS_GUIDANCE=
    if [[ $CLOUDX_MODE == advanced ]]; then
      cloudx-coach "$CLOUDX_CHALLENGE"
    else
      cloudx_coach_prompt
    fi
  }
  cloudx-mode() {
    case "$1" in
      beginner|intermediate|advanced|adaptive)
        export CLOUDX_MODE="$1"
        CLOUDX_PREVIOUS_GUIDANCE=
        echo "Coach mode: $1. Use cloudx-coach for help at any time." ;;
      *) echo 'Usage: cloudx-mode beginner|intermediate|advanced|adaptive'; return 2 ;;
    esac
  }
  cloudx_detect() {
    # Only fixed tool names and challenge IDs survive this call.
    local cmd="$1"
    case "$cmd" in
      mkdir\ *|cd\ *|ls\ *|cat\ *|chmod\ *|cp\ *|grep\ *|find\ *|sha256sum\ *|tar\ *|printf\ *|echo\ *|touch\ *|nano\ *|vi\ *|vim\ *|stat\ *|wc\ *|mv\ *|less\ *|head\ *|tail\ *|diff\ *|sort\ *|awk\ *|sed\ *|tee\ *|getfacl\ *)
        CLOUDX_TOOL=${cmd%% *}
        [[ $CLOUDX_AUTO == 1 ]] || return 0
        if [[ $cmd =~ (cloudx-practice-|/opt/cloudx/fixtures/)(0[1-9]|1[0-9]|2[0-5])([^0-9]|$) ]]; then
          CLOUDX_PATH_ID=${BASH_REMATCH[2]}
          export CLOUDX_CHALLENGE="$CLOUDX_PATH_ID"
        elif [[ $cmd == *legacy-backups* || $cmd == *reflection.txt* ]]; then
          CLOUDX_PATH_ID=01
          export CLOUDX_CHALLENGE=01
        fi ;;
      cloudx-check\ *|cloudx-try\ *|cloudx-progress\ *)
        if [[ $CLOUDX_AUTO == 1 && $cmd =~ ^cloudx-(check|try|progress)[[:space:]]+(0[1-9]|1[0-9]|2[0-5])$ ]]; then
          CLOUDX_PATH_ID=${BASH_REMATCH[2]}
          export CLOUDX_CHALLENGE="$CLOUDX_PATH_ID"
        fi ;;
    esac
    return 0
  }
  cloudx_coach_prompt() {
    local rc=$? guidance tip= tool=$CLOUDX_TOOL
    CLOUDX_TOOL=
    if [[ $CLOUDX_AUTO == 1 && -z $CLOUDX_PATH_ID ]]; then
      if [[ $PWD =~ /(cloudx-practice-|opt/cloudx/fixtures/)(0[1-9]|1[0-9]|2[0-5])(/|$) ]]; then
        CLOUDX_CHALLENGE=${BASH_REMATCH[2]}
      elif [[ $PWD == "$HOME/legacy-backups" || $PWD == "$HOME/legacy-backups/"* ]]; then
        CLOUDX_CHALLENGE=01
      fi
    fi
    CLOUDX_PATH_ID=
    export CLOUDX_CHALLENGE
    [[ $CLOUDX_MODE == advanced ]] && return "$rc"
    if (( rc != 0 && rc != 130 )) && [[ -n $tool && $CLOUDX_MODE != intermediate ]]; then
      case "$tool:$rc" in
        *:127) tip="Command unavailable. Check spelling and command -v $tool." ;;
        grep:1) tip="grep found no match. Check spelling, case and the selected log." ;;
        sha256sum:1) tip="Read the checksum message. A mismatch can be expected. Missing files may mean the wrong directory." ;;
        chmod:*|cd:*|cat:*|ls:*|mkdir:*|cp:*|mv:*|touch:*) tip="Check pwd and ls -ld on the parent. Verify your path and permissions." ;;
        tar:*) tip="Check archive paths and the working directory before retrying." ;;
      esac
    fi
    guidance=$(cloudx-coach --prompt "$CLOUDX_CHALLENGE")
    if [[ -n $tip ]]; then
      guidance="   $tool (exit $rc)  $tip"$'\n'"$guidance"
    fi
    if [[ -n $guidance && $guidance != "$CLOUDX_PREVIOUS_GUIDANCE" ]]; then
      printf '%s\n' "$guidance"
      CLOUDX_PREVIOUS_GUIDANCE=$guidance
    fi
    return "$rc"
  }
  if [[ -z "$(trap -p DEBUG)" ]]; then
    trap 'cloudx_detect "$BASH_COMMAND"' DEBUG
  fi
  if [[ $(declare -p PROMPT_COMMAND 2>/dev/null) == "declare -a"* ]]; then
    PROMPT_COMMAND=(cloudx_coach_prompt "${PROMPT_COMMAND[@]}")
  else
    PROMPT_COMMAND="cloudx_coach_prompt${PROMPT_COMMAND:+; $PROMPT_COMMAND}"
  fi
  cloudx-welcome
fi
BASH_COACH
chown learner:learner /home/learner/.bashrc
cat > /usr/local/bin/cloudx-check <<'QUIZ'
#!/usr/bin/python3 -I
import random
import sys
sys.path.insert(0, "/opt/cloudx")
import learning as lib
questions = {
    "02": [
        "Which inbound SSH source should the instructor security group allow?",
        "The approved client IPv4 /32",
        "The entire internet",
        "Every private subnet"
    ],
    "09": [
        "Which metadata setting requires IMDSv2 tokens?",
        "HttpTokens required",
        "HttpTokens optional",
        "Public IP enabled"
    ],
    "10": [
        "What root volume setting avoids retaining the disk after instance termination?",
        "Delete on termination",
        "Public access",
        "Versioning"
    ],
    "11": [
        "What controls inbound SSH independently of the subnet route table?",
        "Security group",
        "Internet gateway",
        "Volume encryption"
    ],
    "12": [
        "After EC2 terminates, what must still be deleted to clean up the deployment?",
        "The entire CloudFormation stack",
        "Only the SSH client",
        "Nothing"
    ],
    "13": [
        "At the documented rates, approximately how much is a three-hour t3.micro session before excluded charges?",
        "$0.049",
        "$4.90",
        "$49"
    ],
    "14": [
        "How many S3 public access block settings should remain enabled?",
        "4",
        "0",
        "1"
    ],
    "15": [
        "Which control retains previous object versions for recovery?",
        "Versioning",
        "Encryption alone",
        "Bucket ownership alone"
    ],
    "16": [
        "What describes an intentional difference between the template baseline and remediated resources?",
        "Configuration drift",
        "Disk encryption",
        "DNS resolution"
    ],
    "17": [
        "Which fictional policy is narrower for reading reports?",
        "s3:GetObject on the reports prefix",
        "s3:* on *",
        "Administrator access"
    ],
    "18": [
        "Which supplied finding is the immediate exposure concern?",
        "B: fictional public-readable backup",
        "A: protected empty bucket",
        "C: detached training group"
    ],
    "19": [
        "What does AccessDenied during authorized inventory establish?",
        "The action was denied, not that the resource is absent",
        "The resource definitely does not exist",
        "The account has no resources"
    ],
    "20": [
        "Does a publicly readable backup prove that data was stolen?",
        "No; access history must be established from evidence",
        "Yes, always",
        "Yes, if encryption is enabled"
    ]
}
# Practice answers are public. Quiz success cannot grant any Linux flag.
flags = {
    "02": "CLOUDX{grey-panda}",
    "09": "CLOUDX{black-bear}",
    "10": "CLOUDX{pink-flamingo}",
    "11": "CLOUDX{brown-bison}",
    "12": "CLOUDX{teal-turtle}",
    "13": "CLOUDX{amber-owl}",
    "14": "CLOUDX{violet-hare}",
    "15": "CLOUDX{indigo-seal}",
    "16": "CLOUDX{coral-crane}",
    "17": "CLOUDX{yellow-finch}",
    "18": "CLOUDX{navy-dolphin}",
    "19": "CLOUDX{ivory-eagle}",
    "20": "CLOUDX{crimson-koala}"
}
n = sys.argv[1].zfill(2) if len(sys.argv)==2 else ""
if n not in questions:
    sys.exit("Use cloudx-check for 02 and 09–20, cloudx-progress for Linux or the AWS grader for 03.")
question, correct, *wrong = questions[n]
options = [correct] + wrong
random.shuffle(options)
print(question)
for i, answer in enumerate(options, 1):
    print(f"{i}. {answer}")
try:
    choice = input("Choose 1-3: ").strip()
except (EOFError, KeyboardInterrupt):
    sys.exit("Check cancelled.")
if choice not in ("1", "2", "3"):
    sys.exit("Enter a number from 1 to 3. No attempt recorded.")
passed = options[int(choice)-1] == correct
lib.record(n, "quiz", passed)
print(lib.TOPICS[n][1])
if not passed:
    sys.exit(f"Try again. Use cloudx-why {n} to review the concept.")
print("Knowledge check passed. This verifies an answer only.")
print("Submit on CTFd:", flags[n])
QUIZ
chmod 0755 /usr/local/bin/cloudx-check
systemctl daemon-reload
systemctl enable --now cloudx-auto-grade.timer
