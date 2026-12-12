# Lab Commands

Practical commands for the current instructor-operated Cloudx-CTF pilot. Select and copy a command, then run it in the indicated place. [Getting Started](/getting-started) · [Challenges](/challenges)

[Student Commands](#student-commands) · [Instructor Commands](#instructor-commands) · [AWS Lab Management](#aws-lab-management)

<h2 id="student-commands">Student Commands</h2>

### First steps in the learner shell

Run `whoami` and confirm it prints `learner`. Work only in your assigned shell. Coach is free and runs locally. Use `cloudx-help` if you forget a command.

| Goal | Command | What happens |
| --- | --- | --- |
| Pick a track | `cloudx-path` | Lists all 25 exercises by skill. Use `cloudx-path linux`, `operations`, `security` or `incident` to narrow the list. |
| Get a first step | `cloudx-start 21` | Pins guidance to challenge 21 even if you move. Replace 21 with 01–25. |
| Follow the workspace | `cloudx-start auto` | Restores automatic selection from known paths and commands. This is the default in a new shell. |
| Ask for a hint | `cloudx-coach` | Repeats the current hint. Add a number, as in `cloudx-coach 07`, to ask without pinning. |
| Understand the control | `cloudx-why 04` | Explains why the objective matters. |
| Adjust guidance | `cloudx-mode beginner` | More detail. Use `cloudx-mode adaptive` for the default, `cloudx-mode intermediate` for brief prompts or `cloudx-mode advanced` for on-demand help. |
| Preview work | `cloudx-try 21` | Gives immediate local feedback. The scheduled grader issues Linux flags. |
| Read results | `cloudx-progress` | Shows the latest Linux checks. Add a number to filter, for example `cloudx-progress 21`. |
| Check knowledge | `cloudx-check 09` | Asks one question after the assigned exercise. It checks your answer only. |
| Practice a handover | `cloudx-case` | Three unscored decisions about a fictional incident. |
| Review your work | `cloudx-review` | Lists observed changes, requested checks, next practice and a bookmark when available. |
| Save a summary | `cloudx-review --json` | Prints a flag-free report. Copy it somewhere approved before expiration. |
| Carry prior practice | `cloudx-resume CODE` | Paste the full command printed by the earlier review. This marks previously practiced IDs and cannot award points or flags. |

**Completion** · Use `cloudx-progress` for 01, 04–08 and 21–25. Allow about 20 seconds for a new check. Use `cloudx-check NN` for 02 and 09–20. For 03, work with your instructor on the AWS grader below. Submit earned flags on [Challenges](/challenges) to update the [scoreboard](/scoreboard). Older labs need the latest template for the new commands.

### Challenge 01 · Inspect and explain

```bash
cat ~/README-LAB.txt
ls -l ~/legacy-backups/
```

After your repair, replace the text below with your own explanation of the problem, your change and how to verify legitimate access. The first command replaces the file. Use at least 40 meaningful characters after trimming whitespace.

```bash
printf '%s\n' 'Your own explanation here' > ~/reflection.txt
cat ~/reflection.txt
wc -m ~/reflection.txt
cloudx-progress 01
```

The count includes a newline. Your instructor reviews the reasoning. When finished, ask the instructor to take back control of the session.

<h2 id="instructor-commands">Instructor Commands</h2>

The instructor controls lab access, grading and cleanup. The current pilot uses a supervised learner shell; do not give students the privileged key or credentials.

### Connect from Windows PowerShell

```powershell
ssh -i "C:\path\to\labsuser.pem" ec2-user@PUBLIC_IP
```
On the instructor's Windows computer, replace the example path with the actual path to the **matching private PEM key**, including the filename. In AWS Academy use **AWS Details → SSH key → Download PEM**. Replace `PUBLIC_IP` with the lab instance's address from **CloudFormation → your Cloudx stack → Outputs → PublicIP**, after the stack reaches CREATE_COMPLETE. Keep `ec2-user`. Expect an SSH prompt on the lab instance. Never publish or share the key.

### Check readiness before handing over

```bash
sudo cloud-init status --wait
sudo cloudx-status
```

Confirm initialization, both timers and a fresh assessment. The preflight also shows bootstrap duration and the next timer triggers. If the report is pending, allow one cycle. If a check stays unresolved, review `/var/log/cloudx-bootstrap.log` privately and check the failed service.

### Switch into the learner environment

```bash
sudo su - learner
```
Run in the instructor's EC2 shell. Opens the learner's login shell and home directory; the prompt changes. Students work here under supervision. Resume instructor control before leaving the learner shell.

### Inspect the challenge 01 rubric

```bash
sudo cloudx-grade
```
Run in the **instructor shell**, after leaving the learner shell. It prints a JSON report with a score out of 100, each rubric criterion's possible and earned points and pass status, and feedback describing failed checks. A 100/100 means the automated checks passed; review the learner's explanation separately. The grade checks file state and reflection length, not reasoning accuracy or command history. For supported automatic challenges, learners check cloudx-progress for their flag and submit it to CTFd. Lab assessment does not automatically update the CTFd scoreboard.

### View the latest assessment report

```bash
sudo cat /var/lib/cloudx-ctf/reports/latest-report.json
```
In the instructor shell, displays the latest saved JSON report. Run the assessment first if no report exists.

### Reset challenge 01 only

```bash
sudo cloudx-reset
```
In the instructor shell, restores the training backup's starting permissions and removes the learner's previous reflection. Expect a reset message. **This does not restart or extend the EC2 expiration timer.**

### Check the automatic expiration timer

```bash
sudo systemctl status cloudx-expire.timer
```
In the instructor shell, shows timer status and its scheduled trigger if the timer exists. Press `q` to leave the display. The timer triggers instance shutdown/termination; it does not delete the CloudFormation stack.

<h2 id="aws-lab-management">AWS Lab Management</h2>

### Optional AWS-native assessment

When creating the CloudFormation stack, set `EnableAwsSecurityChallenge=true` to create the optional detached training security group and empty training bucket. The default is true. Keep the practice group detached and bucket empty; modify only assigned training resources.

```bash
python3 ric-disposable-cyberlab/learner-lab-demo/aws_grade.py --stack cloudx-ctf-demo
```
Run from the repository root in the **authorized AWS Academy browser terminal**, not the EC2 learner shell. It requires the repository files, Python 3, AWS CLI, and active approved lab credentials with access to the required read-only APIs. Replace the stack name if yours differs. Expect a JSON score and rubric; access errors mean assessment is unavailable, not a reason to bypass restrictions. The instructor should verify the bucket stays empty and review the learner's reasoning. See the [AWS module guide](https://github.com/hdog27/Cloudx-CTF/blob/main/ric-disposable-cyberlab/learner-lab-demo/AWS-SECURITY-MODULE.md).

### Delete the stack and verify cleanup

1. In AWS Console, select the same authorized region used for deployment (the guide uses **us-east-1**). Open **CloudFormation → Stacks** and select your Cloudx-CTF stack, such as `cloudx-ctf-demo`.
2. Choose **Delete**, confirm, and wait for **DELETE_COMPLETE**. If deletion fails, inspect the stack Events and resolve the reported resource issue. Do not delete AWS Academy-managed stacks.
3. Check the CloudFormation Resources/Events and the relevant EC2 instances, EBS volumes, public IP allocations and networking resources. If the optional module was enabled, also verify that its empty training bucket and detached practice security group are gone. Only remove resources belonging to your lab.

**The EC2 expiration timer terminates the instance; it does not delete the entire stack.** The instructor must delete the stack and verify cleanup separately.
