# Guided Cloudx-CTF pilot

## Current portal

The Proxmox-hosted CTFd site lists 25 challenges. Linux checks, knowledge checks and an external AWS grader supply practice flags. See [completion methods](../../learner-lab-demo/COACH-GUIDE.md). No instructor-issued code is needed. The hosted version of 19 is a fictional defensive debrief.

## Reproduce the catalog

Use a reviewed checkout on an authorized instructor system. Keep `completion-flags.json` beside the seeder. Run from this folder, targeting only a CTFd origin you control. Never put tokens on the command line or in chat. Use the private prompt and revoke the temporary token afterward.

```bash
python3 seed_challenges.py --url https://your-ctfd.example
python3 seed_challenges.py --url https://your-ctfd.example --manifest expanded-challenges.json
```

The client validates the practice manifest and adds hidden entries. Existing challenge numbers are skipped, including renamed titles. Review every new entry, hints, [point costs](HINT-POLICY.md) and static flags before publishing. The public practice keys are unsuitable for a secure exam. Existing scores and unlocks are independent. If an import stops, inspect the partial hidden entry before retrying.

## Site content

The [homepage](pages/index.html) uses HTML. [Getting Started](pages/getting-started.md) and [Lab Commands](pages/lab-commands.md) use Markdown. These are source snapshots of the three published pages. CTFd does not automatically update from GitHub. Confirm the four starter links refer to the local challenge IDs when reusing on another site. Preserve page routes, formatting, authentication and visibility.

## Local browser-based instructor console (optional)
First SSH into the assigned running EC2 instance manually and confirm the host key using trusted AWS evidence. Then, from your local clone and a second PowerShell window:
```powershell
python ric-disposable-cyberlab/frontend/ctfd/lab_console.py --host NEW_PUBLIC_IP --key "C:\path\to\labsuser.pem"
```
Open http://127.0.0.1:8765. Read the mission, expand hints/solution, and click Grade Me to run the existing instructor grader over SSH. Use your other SSH terminal to make changes as learner, and return to the instructor shell to reset. The browser binds only to loopback on the instructor workstation; do not proxy it publicly or expose it to students. No credentials or AWS public IPs are embedded. This is a separate local tool, not a CTFd plugin. Run with Python 3 and OpenSSH. No third-party dependencies.

The deployed catalog has been tested by the deployment operator for hint access and incorrect-code feedback. The optional private console and automated website-to-AWS integration have not been validated live. Do not expose privileged endpoints or share AWS Academy credentials.
