# Guided Cloudx-CTF pilot

The default CloudFormation path preserves the validated Linux lab; the optional AWS module adds a new configuration exercise. The 20-entry catalog provides guided missions and hints. The first uses the proven local Linux grader; the second is a read-only AWS configuration review requiring instructor validation, and the third covers optional AWS-native remediation. A completion code is manually issued after instructor approval. This is not automatic score submission or per-student authorization.

## Deployment status (December 9, 2026)

The deployment operator reports that all 20 entries and the illustrated Getting Started page are live on the existing Proxmox-hosted CTFd site, and persisted after restart. The installer instructions below are for reproducing the catalog, not a required next step. The hosted platform does not require a Windows PC or the optional local console.

## Add entries to a new or existing CTFd installation
Use the **Proxmox guest hosting CTFd**, not a Windows PC or AWS EC2 instance. No Git clone or persistent installer is required. Open the guest's Linux console. With `curl` and Python 3 installed, download the two files into a temporary directory and run the seeder:

```bash
work=$(mktemp -d)
base=https://raw.githubusercontent.com/hdog27/Cloudx-CTF/main/ric-disposable-cyberlab/frontend/ctfd
curl -fsSL "$base/seed_challenges.py" -o "$work/seed_challenges.py" && curl -fsSL "$base/challenges.json" -o "$work/challenges.json" && python3 "$work/seed_challenges.py"
```

The seeder is a one-time HTTPS API client, not a service. It writes challenge content to CTFd's existing database through its API. Your PC does not need to stay on.
In CTFd as administrator, create an access token under Settings → Access Tokens. Enter it into the script's private prompt, not a chat or shell command. The script creates three **hidden** standard challenges with random instructor-only static completion codes and paid hint/solution entries according to [hint policy](HINT-POLICY.md). Review the entries, hints and flags in Admin Panel → Challenges, then publish only in a supervised pilot. Revoke the API token when done. Existing same-name challenges are skipped; if a run fails partway through, review the hidden entry in Admin Panel before retrying. No automatic writes to the hosted site occur until you run the script. Static codes are not bound to individual learners; do not use them as secure proof in a public competition.

## Local browser-based instructor console (optional)
First SSH into the assigned running EC2 instance manually and confirm the host key using trusted AWS evidence. Then, from your local clone and a second PowerShell window:
```powershell
python ric-disposable-cyberlab/frontend/ctfd/lab_console.py --host NEW_PUBLIC_IP --key "C:\path\to\labsuser.pem"
```
Open http://127.0.0.1:8765. Read the mission, expand hints/solution, and click Grade Me to run the existing instructor grader over SSH. Use your other SSH terminal to make changes as learner, and return to the instructor shell to reset. The browser binds only to loopback on the instructor workstation; do not proxy it publicly or expose it to students. No credentials or AWS public IPs are embedded. This is a separate local tool, not a CTFd plugin. Run with Python 3 and OpenSSH. No third-party dependencies.

The deployed catalog has been tested by the deployment operator for hint access and incorrect-code feedback. The optional private console and automated website-to-AWS integration have not been validated live. Do not expose privileged endpoints or share AWS Academy credentials.
