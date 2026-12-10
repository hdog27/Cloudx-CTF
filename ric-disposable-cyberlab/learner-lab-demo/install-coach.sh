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
FLAGS
chmod 0600 /var/lib/cloudx-flags/answers.txt
install -d -m 0755 /var/lib/cloudx-progress
cat > /usr/local/bin/cloudx-coach <<'COACH'
#!/usr/bin/env python3
import os, stat, sys
from pathlib import Path
n = (sys.argv[1] if len(sys.argv)>1 else os.getenv("CLOUDX_CHALLENGE","01")).zfill(2)
advice = dict(line.split("|",1) for line in Path("/opt/cloudx/guidance.txt").read_text().splitlines())
if n not in advice: sys.exit("Choose 01-20.")
p = Path.home() / ("cloudx-practice-"+n)
def mode(p):
    try: return stat.S_IMODE(p.stat().st_mode)
    except OSError: return -1
def guide():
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
        return "Verify before and after changing your document; then cloudx-check 05."
    elif n=="06":
        if not (p/"app.conf.bak").is_file(): return "Make a backup of your configuration."
        if mode(p/"app.conf.bak")!=0o600: return "Protect your backup."
        return "Verify checksum after restoring the original; then cloudx-check 06."
    elif n=="08":
        if mode(p)!=0o755: return "Create the directory and inspect traversal permissions."
        if mode(p/"public.txt")!=0o644 or mode(p/"private.txt")!=0o600: return "Create both files and check their modes."
    else: return advice[n] + (" Run cloudx-check "+n+" when ready." if n!="03" else " Use the AWS grader in your authorized browser terminal.")
    return "Check cloudx-progress for your verified result and flag."
print("Cloudx Coach "+n+": "+guide())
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
TimeoutStartSec=60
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
  cloudx-start() {
    if [[ "$1" =~ ^(0[1-9]|1[0-9]|20)$ ]]; then
      export CLOUDX_CHALLENGE="$1"
      cloudx-coach "$1"
    else
      echo 'Usage: cloudx-start 01 through 20'
    fi
  }
  cloudx_coach_prompt() {
    local guidance
    guidance=$(cloudx-coach "$CLOUDX_CHALLENGE")
    if [[ "$guidance" != "$CLOUDX_PREVIOUS_GUIDANCE" ]]; then
      printf '%s\n' "$guidance"
      CLOUDX_PREVIOUS_GUIDANCE=$guidance
    fi
  }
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
entry = next((x for x in questions if x[0]==n),None)
if entry is None:
    sys.exit("Use cloudx-check for a knowledge-check challenge; use cloudx-progress for 01, 04, 08 and the AWS grader for 03.")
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
