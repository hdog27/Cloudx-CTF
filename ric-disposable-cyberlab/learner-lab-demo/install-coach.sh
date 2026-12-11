#!/bin/bash
set -euo pipefail
install -d -m 0755 /opt/cloudx
cat > /opt/cloudx/guidance.txt <<'GUIDANCE'
01|Inspect backup modes; preserve owner read access; explain the repair.
02|Inspect EC2 security, storage and metadata in the assigned stack.
03|Locate the training group and bucket; check CIDR and versioning.
04|Create directory and file; inspect modes with ls -ld and ls -l.
05|Use sha256sum to verify a document before and after changing it.
06|Copy configuration, record checksum, change original, restore and verify.
07|Filter supplied auth.log with grep; count failures and identify account.
08|Create public/private files; check directory traversal and observer access.
09|Find metadata options in EC2 Details; explain IMDSv2.
10|Inspect root volume encryption and delete-on-termination.
11|Map VPC, subnet, routes, gateway and SSH boundary.
12|Inspect expiration timer and list resources remaining after termination.
13|Multiply hourly rates by runtime; distinguish modeled and actual cost.
14|Review all four public access blocks on the assigned bucket.
15|Compare bucket encryption, ownership and versioning.
16|Compare baseline with remediated resources after challenge 03.
17|Compare fictional policies by action and resource scope.
18|Rank fictional findings by exposure; consider detached resources.
19|Follow the instructor-supervised Pacu guide and compare authorized inventory with stack resources.
20|Separate known facts from unknowns; plan evidence retention and cleanup.
21|Use a text editor or printf to create the practice file.
22|Use find and ls to examine file modes.
23|Use grep to select matching lines.
24|Use sha256sum -c to verify a manifest.
25|Use tar to create a compressed archive.
GUIDANCE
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
cat > /usr/local/bin/cloudx-local-check <<'LOCAL_CHECK'
#!/usr/bin/env python3
import hashlib, stat, sys, tarfile
from pathlib import Path
FIX=Path("/opt/cloudx/fixtures")
def mode(p):
    return stat.S_IMODE(p.stat().st_mode)
def read(p):
    if not p.is_file() or p.stat().st_size>1048576: raise ValueError("Expected small regular training file")
    return p.read_bytes()
def sha(p):
    return hashlib.sha256(read(p)).hexdigest()
def manifest(p,name):
    parts=read(p).decode().strip().split()
    if len(parts)!=2 or parts[1].lstrip("*")!=name or len(parts[0])!=64: raise ValueError("Invalid checksum manifest")
    int(parts[0],16)
    return parts[0].lower()
def check(n,home):
    p=home/("cloudx-practice-"+n)
    if n=="05":
        return bool(read(p/"document.txt")) and sha(p/"document.txt")!=manifest(p/"checksums.txt","document.txt")
    if n=="06":
        return mode(p/"app.conf.bak")==0o600 and sha(p/"app.conf")==sha(p/"app.conf.bak")==manifest(p/"original.sha256","app.conf")
    if n=="07":
        expected=b"09:01 login failure demo\n09:02 login failure demo\n09:04 login failure demo\n"
        return read(p/"count.txt").strip()==b"3" and read(p/"failures.txt")==expected
    if n=="21":
        return mode(p/"sshd_config")==0o600 and sorted(read(p/"sshd_config").decode().splitlines())==["PasswordAuthentication no","PermitRootLogin no"]
    if n=="22":
        return sorted(read(p/"inventory.txt").decode().splitlines())==["app.conf","service.conf"]
    if n=="23":
        return read(p/"denied.log")==b"".join(l for l in read(FIX/"23/events.log").splitlines(keepends=True) if b" DENIED " in l)
    if n=="24":
        return read(p/"changed.txt").strip()==b"settings.conf"
    if n=="25":
        a=p/"evidence.tar.gz"
        if mode(a)!=0o600 or a.stat().st_size>1048576: return False
        with tarfile.open(a,"r:gz") as t:
            members=t.getmembers()
            if sorted(m.name for m in members)!=["events.log","report.txt"]: return False
            return all(m.isfile() and m.size<=1048576 and t.extractfile(m).read()==read(FIX/"25"/m.name) for m in members)
    return False
if __name__=="__main__":
    try: sys.exit(0 if check(sys.argv[1],Path.home()) else 1)
    except (OSError,ValueError,IndexError,tarfile.TarError): sys.exit(1)
LOCAL_CHECK
chmod 0755 /usr/local/bin/cloudx-local-check
cat > /usr/local/bin/cloudx-coach <<'COACH'
#!/usr/bin/env python3
import os, stat, sys, subprocess
from pathlib import Path
n = (sys.argv[1] if len(sys.argv)>1 else os.getenv("CLOUDX_CHALLENGE","01")).zfill(2)
advice = dict(line.split("|",1) for line in Path("/opt/cloudx/guidance.txt").read_text().splitlines())
if n not in advice: sys.exit("Choose 01-25.")
p = Path.home() / ("cloudx-practice-"+n)
def mode(p):
    try: return stat.S_IMODE(p.stat().st_mode)
    except OSError: return -1
def guide():
    if n in ("05","06","07","21","22","23","24","25"):
        try:
            if subprocess.run(["/usr/local/bin/cloudx-local-check",n],timeout=3).returncode==0: return "Objectives verified locally. Check cloudx-progress for your flag."
        except (OSError,subprocess.SubprocessError): pass
    if n=="01":
        if mode(Path.home()/"legacy-backups/app.conf.bak")!=0o600: return "Inspect backup permissions; try chmod --help."
        f=Path.home()/"reflection.txt"
        if not f.is_file() or f.stat().st_size<40: return "Write your reflection (40 characters minimum)."
    elif n=="04":
        if mode(p)!=0o700: return "Create a private directory; inspect with ls -ld."
        if mode(p/"notes.txt")!=0o600: return "Create notes.txt and restrict its permissions."
    elif n=="05":
        if not (p/"document.txt").is_file(): return "Create document.txt with fake text."
        if not (p/"checksums.txt").is_file(): return "Save a SHA-256 checksum manifest."
        return "Preserve the original checksum and change the document; then check progress."
    elif n=="06":
        if not (p/"app.conf.bak").is_file(): return "Make a backup of your configuration."
        if mode(p/"app.conf.bak")!=0o600: return "Protect your backup."
        return "Restore the configuration, preserve the original checksum, and check progress."
    elif n=="08":
        if mode(p)!=0o755: return "Create the directory and inspect traversal permissions."
        if mode(p/"public.txt")!=0o644 or mode(p/"private.txt")!=0o600: return "Create both files and check their modes."
    elif n in ("07","21","22","23","24","25"):
        if not p.is_dir(): return "Create your practice directory: mkdir -p ~/cloudx-practice-"+n
        target={"07":"failures.txt","21":"sshd_config","22":"inventory.txt","23":"denied.log","24":"changed.txt","25":"evidence.tar.gz"}[n]
        if not (p/target).is_file(): return "Create "+target+" in your workspace. "+advice[n]
        return "Output exists but checks are incomplete. Review the required content and permissions, then check progress."
    else: return advice[n] + (" Run cloudx-check "+n+" when ready." if n!="03" else " Use the AWS grader in your authorized browser terminal.")
    return "Check cloudx-progress for your verified result and flag."
print("💡 Cloudx Coach "+n+": "+guide())
COACH
chmod 0755 /usr/local/bin/cloudx-coach
cat > /usr/local/bin/cloudx-progress <<'PROGRESS'
#!/bin/bash
cat /var/lib/cloudx-progress/latest.txt 2>/dev/null || echo 'Assessment pending.'
PROGRESS
chmod 0755 /usr/local/bin/cloudx-progress
cat > /usr/local/bin/cloudx-auto-grade <<'AUTO'
#!/usr/bin/env python3
import json, os, subprocess, tempfile
from pathlib import Path
d=Path("/var/lib/cloudx-progress")
flags=dict(line.split() for line in Path("/var/lib/cloudx-flags/answers.txt").read_text().splitlines())
lines=[]
try:
    subprocess.run(["/usr/local/bin/cloudx-grade"],stdout=subprocess.DEVNULL,check=True,timeout=20)
    r=json.loads(Path("/var/lib/cloudx-ctf/reports/latest-report.json").read_text())
    lines.append("01: %s/100 - %s"%(r["score"],r["feedback"]))
    if r["complete"]: lines.append("01 flag: "+flags["01"])
except (OSError,ValueError,subprocess.SubprocessError): lines.append("01 assessment unavailable.")
for n,checks in [("04",[("","700"),("notes.txt","600")]),("08",[("","755"),("public.txt","644"),("private.txt","600")])]:
    try:
        ok=True
        for f,m in checks:
            path="/home/learner/cloudx-practice-"+n+"/"+f
            args=["runuser","-u","learner","--","test","-f" if f else "-d",path]
            ok=ok and subprocess.run(args,timeout=2).returncode==0
            ok=ok and subprocess.check_output(["runuser","-u","learner","--","stat","-c","%a",path],timeout=2,text=True).strip()==m
        if n=="08" and ok:
            ok=subprocess.run(["runuser","-u","observer","--","test","-r","/home/learner/cloudx-practice-08/public.txt"],timeout=2).returncode==0 and subprocess.run(["runuser","-u","observer","--","test","-r","/home/learner/cloudx-practice-08/private.txt"],timeout=2).returncode==1
    except (OSError,subprocess.SubprocessError): ok=False
    lines.append(n+" flag: "+flags[n] if ok else n+": objectives incomplete")
for n in ("05","06","07","21","22","23","24","25"):
    try:
        ok=subprocess.run(["runuser","-u","learner","--","/usr/local/bin/cloudx-local-check",n],timeout=3).returncode==0
    except (OSError,subprocess.SubprocessError): ok=False
    lines.append(n+" flag: "+flags[n] if ok else n+": objectives incomplete")
with tempfile.NamedTemporaryFile(mode="w",dir=d,delete=False) as f:
    f.write("\n".join(lines)+"\n")
    name=f.name
os.chmod(name,0o644)
os.replace(name,d/"latest.txt")
AUTO
chmod 0700 /usr/local/bin/cloudx-auto-grade
cat > /etc/systemd/system/cloudx-auto-grade.service <<'SERVICE'
[Service]
Type=oneshot
ExecStart=/usr/local/bin/cloudx-auto-grade
TimeoutStartSec=90
SERVICE
cat > /etc/systemd/system/cloudx-auto-grade.timer <<'TIMER'
[Timer]
OnActiveSec=5s
OnUnitActiveSec=1min
[Install]
WantedBy=timers.target
TIMER
cat >> /home/learner/.bashrc <<'BASH_COACH'
if [[ $- == *i* ]]; then
  CLOUDX_CHALLENGE=01
  CLOUDX_AUTO=1
  cloudx-start() {
    if [[ "$1" == auto ]]; then
      CLOUDX_AUTO=1
      cloudx_coach_prompt
    elif [[ "$1" =~ ^(0[1-9]|1[0-9]|2[0-5])$ ]]; then
      CLOUDX_AUTO=0
      export CLOUDX_CHALLENGE="$1"
      cloudx-coach "$1"
    else
      echo 'Usage: cloudx-start auto or 01 through 25'
    fi
  }
  cloudx_detect() {
    [[ "$CLOUDX_AUTO" == 1 ]] || return 0
    # Inspect only the current shell command for known practice paths.
    # Retain the challenge number, not the command or its arguments.
    local cmd="$1"
    case "$cmd" in
      mkdir\ *|cd\ *|ls\ *|cat\ *|chmod\ *|cp\ *|grep\ *|find\ *|sha256sum\ *|tar\ *|printf\ *|echo\ *|touch\ *|nano\ *|vi\ *|vim\ *)
        if [[ "$cmd" =~ (cloudx-practice-|/opt/cloudx/fixtures/)(0[1-9]|1[0-9]|2[0-5])([^0-9]|$) ]]; then
          export CLOUDX_CHALLENGE="${BASH_REMATCH[2]}"
        elif [[ "$cmd" == *legacy-backups* || "$cmd" == *reflection.txt* ]]; then
          export CLOUDX_CHALLENGE=01
        fi
        ;;
    esac
    return 0
  }
  cloudx_coach_prompt() {
    local guidance
    if [[ "$CLOUDX_AUTO" == 1 ]]; then
      if [[ "$PWD" =~ /cloudx-practice-(0[1-9]|1[0-9]|2[0-5])(/|$) ]]; then
        CLOUDX_CHALLENGE="${BASH_REMATCH[1]}"
      elif [[ "$PWD" == "$HOME/legacy-backups" || "$PWD" == "$HOME/legacy-backups/"* ]]; then
        CLOUDX_CHALLENGE=01
      fi
    fi
    export CLOUDX_CHALLENGE
    guidance=$(cloudx-coach "$CLOUDX_CHALLENGE")
    if [[ "$guidance" != "$CLOUDX_PREVIOUS_GUIDANCE" ]]; then
      printf '%s\n' "$guidance"
      CLOUDX_PREVIOUS_GUIDANCE=$guidance
    fi
    return 0
  }
  # Preserve an existing DEBUG trap rather than replacing another integration.
  if [[ -z "$(trap -p DEBUG)" ]]; then
    trap 'cloudx_detect "$BASH_COMMAND"' DEBUG
  fi
  if [[ -n "$PROMPT_COMMAND" ]]; then
    PROMPT_COMMAND="cloudx_coach_prompt; $PROMPT_COMMAND"
  else
    PROMPT_COMMAND=cloudx_coach_prompt
  fi
fi
BASH_COACH
chown learner:learner /home/learner/.bashrc
cat > /usr/local/bin/cloudx-check <<'QUIZ'
#!/usr/bin/env python3
import random, sys
from pathlib import Path
questions = [["02","Which inbound SSH source should the instructor security group allow?","The approved client IPv4 /32","The entire internet","Every private subnet"],["05","After changing a document, what should checking its original SHA-256 manifest report?","A mismatch","A guaranteed match","A new authenticated identity"],["06","What verifies the restored configuration against its original baseline?","Matching the original checksum","Checking its filename only","Deleting the checksum"],["07","How many failures appear for demo in the supplied auth.log?","3","1","5"],["09","Which metadata setting requires IMDSv2 tokens?","HttpTokens required","HttpTokens optional","Public IP enabled"],["10","What root volume setting avoids retaining the disk after instance termination?","Delete on termination","Public access","Versioning"],["11","What controls inbound SSH independently of the subnet route table?","Security group","Internet gateway","Volume encryption"],["12","After EC2 terminates, what must still be deleted to clean up the deployment?","The entire CloudFormation stack","Only the SSH client","Nothing"],["13","At the documented rates, approximately how much is a three-hour t3.micro session before excluded charges?","$0.049","$4.90","$49"],["14","How many S3 public access block settings should remain enabled?","4","0","1"],["15","Which control retains previous object versions for recovery?","Versioning","Encryption alone","Bucket ownership alone"],["16","What describes an intentional difference between the template baseline and remediated resources?","Configuration drift","Disk encryption","DNS resolution"],["17","Which fictional policy is narrower for reading reports?","s3:GetObject on the reports prefix","s3:* on *","Administrator access"],["18","Which supplied finding is the immediate exposure concern?","B: fictional public-readable backup","A: protected empty bucket","C: detached training group"],["19","What does AccessDenied during authorized inventory establish?","The action was denied, not that the resource is absent","The resource definitely does not exist","The account has no resources"],["20","Does a publicly readable backup prove that data was stolen?","No; access history must be established from evidence","Yes, always","Yes, if encryption is enabled"]]
n = sys.argv[1].zfill(2) if len(sys.argv)==2 else ""
entry = next((x for x in questions if x[0]==n and n not in ("05","06","07")),None)
if entry is None:
    sys.exit("Use cloudx-check for a knowledge-check challenge; use cloudx-progress for 01, 04-08, 21-25 and the AWS grader for 03.")
_, question, correct, *wrong = entry
options = [correct]+wrong
random.shuffle(options)
print(question)
for i, answer in enumerate(options,1): print(str(i)+". "+answer)
try:
    choice=int(input("Choose 1-3: "))
except (ValueError,EOFError): sys.exit("Enter a number.")
if not 1<=choice<=3 or options[choice-1]!=correct:
    sys.exit("Not quite. Review cloudx-coach "+n+" and try again.")
print("Knowledge check passed. This verifies an answer, not live machine state.")
print("Submit the matching flag printed by the practice checker.")
# Public practice flags, not secure examination secrets.
flags = ["blue-otter","grey-panda","red-fox","green-gecko","silver-wolf","golden-lynx","purple-raven","white-tiger","black-bear","pink-flamingo","brown-bison","teal-turtle","amber-owl","violet-hare","indigo-seal","coral-crane","yellow-finch","navy-dolphin","ivory-eagle","crimson-koala"]
print("CLOUDX{"+flags[int(n)-1]+"}")
QUIZ
chmod 0755 /usr/local/bin/cloudx-check
systemctl daemon-reload
systemctl enable --now cloudx-auto-grade.timer
