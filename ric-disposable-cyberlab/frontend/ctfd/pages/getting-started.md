# Getting Started

**Students** · Start below with your assigned learner shell. **Instructors** · [Jump to the illustrated AWS guide](#instructor-deployment) or [check the lab commands](/lab-commands#instructor-commands).

## Student quick start

1. Sign in to [Challenges](/challenges) and follow your assignment. If you can choose, start with **04 · Private Workspace**. Ask your instructor to open the learner shell. Students skip AWS provisioning.
2. Run `whoami` in the lab. **Pause here.** Does it print `learner`? If it shows anything else, ask your instructor before proceeding. Never use an instructor key or AWS credentials.
3. Run `cloudx-start 04`. Coach will suggest a first step. Make a practice directory and a notes file with fake text. Run `cloudx-try 04` to preview the next objective. Why do the directory and file need different permissions?
4. Correct your work and run `cloudx-progress 04` after the next check, normally around 20 seconds. **Pause here.** A preview can pass before the grader refreshes. Look for an earned flag.
5. Paste that flag into challenge 04 and submit. Confirm the result on the [scoreboard](/scoreboard). Run `cloudx-review` before the session ends and copy the practice bookmark if you want to resume later. Tell your instructor when done.

**Prefer to explore?** Run `cloudx-start auto` to resume automatic challenge detection. Coach responds to common commands, recognized practice paths and your working directory. `cloudx-coach` repeats the current guidance. `cloudx-help` lists the commands.

## Choose a learning path

| Practice | Suggested order | In the learner shell |
| --- | --- | --- |
| Linux fundamentals | 04 → 01 → 08 → 21 → 22 → 05 → 06 | `cloudx-path linux` |
| Cloud operations | 02 → 09 → 10 → 11 → 13 → 12 | `cloudx-path operations` |
| Cloud security review | 17 → 14 → 15 → 03 → 16 → 19 | `cloudx-path security` |
| Incident response | 07 → 23 → 24 → 25 → 18 → 20 | `cloudx-path incident` |

Try `cloudx-case` for a quick incident handoff. You’ll decide what a fictional report proves, what remains unknown and what to do next. This practice drill costs no points.

## How to finish

| Challenge | Where to find your flag |
| --- | --- |
| 01, 04–08, 21–25 | Run `cloudx-progress` in the learner shell. For 01, the sample marker inside the backup is a clue. Use the flag from your assessment. |
| 02 and 09–20 | After the exercise, run `cloudx-check NN` in the learner shell, replacing NN with the challenge number. This checks knowledge. Keep your working evidence for review. |
| 03 | Ask your instructor to run the read-only AWS grader in the authorized browser terminal. Use its flag when all checks pass. |

**Scoring** · Only a successful submission on CTFd updates website points. Coach is free. The first website hint costs 5 points, the second costs 10 more and the full solution costs another 20. Unlocking all three uses 35 points.

**Need a command?** Open the [Lab Commands reference](/lab-commands) or read the [Coach guide](https://github.com/hdog27/Cloudx-CTF/blob/main/ric-disposable-cyberlab/learner-lab-demo/COACH-GUIDE.md). Use the latest lab template for these commands. The instructor launches and removes the lab.

## Linux terminal quick reference (student)

For the current supervised Linux lab, ask the instructor to open the learner shell. Run these commands inside that shell, not on your own Windows or macOS computer.

| Command | Purpose |
| --- | --- |
| `whoami` | Confirm which Linux user you are (expect learner). |
| `pwd` | Show your current directory. |
| `ls` / `ls -l` | List files / show permissions, owners and other details. |
| `cd DIRECTORY` | Enter a directory by replacing DIRECTORY with its name. |
| `cd ..` / `cd ~` | Move up one directory / return to your home directory. |
| `cat README-LAB.txt` | Read the challenge instructions from your home directory. |
| `cat FILENAME` | Read a training file, replacing FILENAME with its actual name. |
| `ls -l FILENAME` | Inspect a training file's permissions before and after a change. |

### Challenge 01 only · Your reflection

Write your own explanation in `~/reflection.txt`. Describe the exposure, the fix and how you would verify that the correct person still has access. Use at least 40 characters after trimming whitespace. The grader counts characters. Your instructor reviews the reasoning.

<h2 id="instructor-deployment">Instructor deployment guide</h2>

Take a starting budget screenshot and note the time before launching. Keep a record of deployment, readiness, the student outcome, expiration, complete deletion and ending usage. [Open the run checklist](https://github.com/hdog27/Cloudx-CTF/blob/main/ric-disposable-cyberlab/learner-lab-demo/VALIDATION.md).

Select a screenshot to open it at full size. These 11 annotated screenshots walk through deployment in AWS Academy Learner Lab (not Cloud Foundations Sandbox).

## 0. Obtain AWS access

Choose one route; a personal AWS account is not a prerequisite for AWS Academy.

**Route A — AWS Academy**

- Visit [AWS Academy](https://aws.amazon.com/training/awsacademy/) or read the [AWS Academy FAQ](https://aws.amazon.com/training/awsacademy/faq/). AWS Academy is an institutional education program; it is not a public self-service Learner Lab signup.
- If your institution participates, contact its AWS Academy coordinator to obtain educator access or accept the course invitation from your educator.
- Sign in using the account associated with your institution's invitation. Open the course that includes AWS Academy Learner Lab.
- Confirm access to Learner Lab, your available budget and the authorized AWS region. Continue to Step 1.

**Route B — Personal or organization-managed AWS account**

- If you have no AWS account, follow the [official account creation instructions](https://aws.amazon.com/resources/create-account/). Choose a plan appropriate for your needs and review [AWS Free Tier eligibility and limits](https://aws.amazon.com/free/).
- If using an organization account, obtain permission from its administrator. Enable MFA, use an authorized non-root identity with suitable permissions, and configure billing alerts and budget controls.
- Free Tier eligibility does not guarantee a zero-cost deployment or access to every service. Review the [Cloudx cost estimate](https://github.com/hdog27/Cloudx-CTF/blob/main/ric-disposable-cyberlab/docs/cost-analysis.md).
- Open the [AWS Management Console](https://console.aws.amazon.com/), select us-east-1, and create or select an EC2 key pair that you control. Keep its private key securely. Skip Learner Lab Steps 1–2 and continue at [Step 3](#3-find-cloudformation); replace the Learner Lab PEM download in Step 6 with your own matching EC2 key. Verify account compatibility before relying on this route.

## 1. Open AWS Academy Learner Lab and start your session

In AWS Academy, open your course's **Modules → AWS Academy Learner Lab → Launch AWS Academy Learner Lab**. Click **Start Lab** (the red indicator in the first screenshot illustrates the initial, not-running state). Make sure the session begins.

<a href="https://raw.githubusercontent.com/hdog27/Cloudx-CTF/main/ric-disposable-cyberlab/learner-lab-demo/screenshots/01-start-learner-lab.webp" target="_blank" rel="noopener noreferrer"><img src="https://raw.githubusercontent.com/hdog27/Cloudx-CTF/main/ric-disposable-cyberlab/learner-lab-demo/screenshots/01-start-learner-lab.webp" alt="AWS Academy Learner Lab, with Start Lab highlighted" style="display:block;max-width:100%;height:auto;margin:1rem auto" class="img-fluid"></a>

## 2. Open the AWS Console

Once the indicator next to **AWS** turns **green**, click the **AWS** link. It opens the AWS Management Console in a new browser tab.

<a href="https://raw.githubusercontent.com/hdog27/Cloudx-CTF/main/ric-disposable-cyberlab/learner-lab-demo/screenshots/02-open-aws-console.webp" target="_blank" rel="noopener noreferrer"><img src="https://raw.githubusercontent.com/hdog27/Cloudx-CTF/main/ric-disposable-cyberlab/learner-lab-demo/screenshots/02-open-aws-console.webp" alt="Running Learner Lab and highlighted AWS link" style="display:block;max-width:100%;height:auto;margin:1rem auto" class="img-fluid"></a>

<h2 id="3-find-cloudformation">3. Find CloudFormation</h2>

In the AWS Management Console, select the **US East (N. Virginia) / us-east-1** Region. Type **CloudFormation** into the top search box and click the CloudFormation service result.

<a href="https://raw.githubusercontent.com/hdog27/Cloudx-CTF/main/ric-disposable-cyberlab/learner-lab-demo/screenshots/03-find-cloudformation.webp" target="_blank" rel="noopener noreferrer"><img src="https://raw.githubusercontent.com/hdog27/Cloudx-CTF/main/ric-disposable-cyberlab/learner-lab-demo/screenshots/03-find-cloudformation.webp" alt="AWS Console search for CloudFormation" style="display:block;max-width:100%;height:auto;margin:1rem auto" class="img-fluid"></a>

## 4. Create a stack

Select **Stacks** in the CloudFormation sidebar. Existing AWS Academy-managed stacks may appear here: do **not** delete or modify them.

Click **Create stack → With new resources (standard)**. Do **not** choose the existing-resources import option.

<a href="https://raw.githubusercontent.com/hdog27/Cloudx-CTF/main/ric-disposable-cyberlab/learner-lab-demo/screenshots/04-create-stack.webp" target="_blank" rel="noopener noreferrer"><img src="https://raw.githubusercontent.com/hdog27/Cloudx-CTF/main/ric-disposable-cyberlab/learner-lab-demo/screenshots/04-create-stack.webp" alt="CloudFormation Stacks view showing Create stack button" style="display:block;max-width:100%;height:auto;margin:1rem auto" class="img-fluid"></a>

<a href="https://raw.githubusercontent.com/hdog27/Cloudx-CTF/main/ric-disposable-cyberlab/learner-lab-demo/screenshots/05-new-resources.webp" target="_blank" rel="noopener noreferrer"><img src="https://raw.githubusercontent.com/hdog27/Cloudx-CTF/main/ric-disposable-cyberlab/learner-lab-demo/screenshots/05-new-resources.webp" alt="Create stack dropdown showing With new resources (standard)" style="display:block;max-width:100%;height:auto;margin:1rem auto" class="img-fluid"></a>

## 5. Upload the Cloudx-CTF template

1. Under **Prerequisite - Prepare template**, select **Choose an existing template**. Under **Specify template → Template source**, select **Upload a template file**.

   <a href="https://raw.githubusercontent.com/hdog27/Cloudx-CTF/main/ric-disposable-cyberlab/learner-lab-demo/screenshots/06-choose-template.webp" target="_blank" rel="noopener noreferrer"><img src="https://raw.githubusercontent.com/hdog27/Cloudx-CTF/main/ric-disposable-cyberlab/learner-lab-demo/screenshots/06-choose-template.webp" alt="Create stack form showing existing template and upload template file selections" style="display:block;max-width:100%;height:auto;margin:1rem auto" class="img-fluid"></a>

2. From the Cloudx-CTF repository, open [cloudx-demo.yaml](https://github.com/hdog27/Cloudx-CTF/blob/main/ric-disposable-cyberlab/learner-lab-demo/cloudx-demo.yaml). Click the **download** icon beside **Raw** in the file toolbar to save `cloudx-demo.yaml` locally.

   <a href="https://raw.githubusercontent.com/hdog27/Cloudx-CTF/main/ric-disposable-cyberlab/learner-lab-demo/screenshots/07-download-yaml.webp" target="_blank" rel="noopener noreferrer"><img src="https://raw.githubusercontent.com/hdog27/Cloudx-CTF/main/ric-disposable-cyberlab/learner-lab-demo/screenshots/07-download-yaml.webp" alt="GitHub source file and its Raw/download controls" style="display:block;max-width:100%;height:auto;margin:1rem auto" class="img-fluid"></a>

3. Back in CloudFormation, click **Choose file** and select your downloaded `cloudx-demo.yaml`. When selected, the template filename appears and CloudFormation generates an S3 URL.

   <a href="https://raw.githubusercontent.com/hdog27/Cloudx-CTF/main/ric-disposable-cyberlab/learner-lab-demo/screenshots/08-upload-complete.webp" target="_blank" rel="noopener noreferrer"><img src="https://raw.githubusercontent.com/hdog27/Cloudx-CTF/main/ric-disposable-cyberlab/learner-lab-demo/screenshots/08-upload-complete.webp" alt="Uploaded cloudx-demo.yaml file selected in CloudFormation" style="display:block;max-width:100%;height:auto;margin:1rem auto" class="img-fluid"></a>

4. Click **Next** to continue to **Specify stack details**. **Do not submit the deployment until you verify your SSH key and source IP below.**

## 6. Configure stack parameters

- **Stack name:** `cloudx-ctf-demo`
- **AllowedSshCidr:** your current public IPv4 address followed by `/32`. Find it on your local computer using `curl -4 https://checkip.amazonaws.com`. This is your SSH *client's* IP, not the terminal address shown inside Vocareum. If using a VPN, use the egress IP you will connect through, and avoid rotating the endpoint.
- **ExistingKeyPair:** select an EC2 key pair for which you actually have the matching private key; `vockey` is only a default, **not** a guarantee that the key is available.
- **EnableAwsSecurityChallenge:** leave at `true` (the default) to deploy all AWS resources needed for challenges 03 and 14–16. Only select `false` if your account cannot create the training security group or S3 bucket; those challenges will then be unavailable. See [AWS module guide](https://github.com/hdog27/Cloudx-CTF/blob/main/ric-disposable-cyberlab/learner-lab-demo/AWS-SECURITY-MODULE.md).
- **InstanceSize:** `t3.micro`
- **RuntimeMinutes:** `90` by default; select 30–180 minutes within your remaining lab session and budget.

Leave AmazonLinuxAmi and optional stack configuration at the defaults unless your instructor specifies otherwise. Check the summary and IAM notices before submitting.

<a href="https://raw.githubusercontent.com/hdog27/Cloudx-CTF/main/ric-disposable-cyberlab/learner-lab-demo/screenshots/09-stack-parameters.webp" target="_blank" rel="noopener noreferrer"><img src="https://raw.githubusercontent.com/hdog27/Cloudx-CTF/main/ric-disposable-cyberlab/learner-lab-demo/screenshots/09-stack-parameters.webp" alt="CloudFormation Specify stack details parameters, with SSH address redacted" style="display:block;max-width:100%;height:auto;margin:1rem auto" class="img-fluid"></a>

> Confirm that you can obtain the private SSH key matching the selected EC2 key pair **before** submitting the stack. In AWS Academy Learner Lab, click **AWS Details → SSH key → Download PEM**. In a personal or organization account, use your own matching EC2 private key instead. Save the file privately on your computer; do **not** choose the PPK file for macOS Terminal, and never publish the private key.

<a href="https://raw.githubusercontent.com/hdog27/Cloudx-CTF/main/ric-disposable-cyberlab/learner-lab-demo/screenshots/10-download-pem.webp" target="_blank" rel="noopener noreferrer"><img src="https://raw.githubusercontent.com/hdog27/Cloudx-CTF/main/ric-disposable-cyberlab/learner-lab-demo/screenshots/10-download-pem.webp" alt="AWS Learner Lab AWS Details showing the Download PEM button" style="display:block;max-width:100%;height:auto;margin:1rem auto" class="img-fluid"></a>

## 7. Verify deployment and SSH access

After you click **Submit** on **Review and create**, CloudFormation shows `CREATE_IN_PROGRESS`. **Wait for the stack to reach `CREATE_COMPLETE`** before trying SSH. Refresh the Stacks/Events view as needed. If the stack fails, check the **Events** tab for the first `CREATE_FAILED` reason. Do not delete or modify AWS Academy-managed stacks.

Take a screenshot of `CREATE_COMPLETE` to document the result. Open the Cloudx-CTF stack's **Outputs** tab and find the `PublicIP` row. Copy this IP address, then in **EC2 → Instances** confirm the instance is still running.

<a href="https://raw.githubusercontent.com/hdog27/Cloudx-CTF/main/ric-disposable-cyberlab/learner-lab-demo/screenshots/11-create-complete-outputs.webp" target="_blank" rel="noopener noreferrer"><img src="https://raw.githubusercontent.com/hdog27/Cloudx-CTF/main/ric-disposable-cyberlab/learner-lab-demo/screenshots/11-create-complete-outputs.webp" alt="CloudFormation CREATE_COMPLETE and Outputs tab, with the public IP redacted" style="display:block;max-width:100%;height:auto;margin:1rem auto" class="img-fluid"></a>

### Connect from Windows (PowerShell)

Save the matching Learner Lab `.pem` private key securely. On Windows, run:

```powershell
ssh -i "C:\path\to\labsuser.pem" ec2-user@PUBLIC_IP
```

Replace the key path and `PUBLIC_IP` with your own. If SSH reports that private key permissions are too open, restrict access to the key file for your Windows account. If SSH times out, confirm your public egress IP still matches the stack's `AllowedSshCidr` parameter (a VPN can change it).

### Connect from macOS

On macOS, with the matching private key file safely saved:

```bash
chmod 400 ~/Downloads/YOUR_PRIVATE_KEY.pem
ssh -i ~/Downloads/YOUR_PRIVATE_KEY.pem ec2-user@PUBLIC_IP
```

Replace filenames and addresses with your own values. Never commit a private key to this repository.

Once connected, run as instructor:

```bash
sudo cloud-init status --wait
sudo test -f /var/lib/cloudx-ctf/ready && echo READY
```

When READY appears, check the timers and report freshness, then capture the initial challenge 01 score. If the report is still pending, wait one grading cycle and check again.

```bash
sudo cloudx-status
sudo cloudx-grade
sudo su - learner
cloudx-help
```

For 01, read `~/README-LAB.txt`, complete the reflection and use `cloudx-progress 01`. Keep the session supervised. The instructor can review the rubric separately. [Open the instructor walkthrough](https://github.com/hdog27/Cloudx-CTF/blob/main/ric-disposable-cyberlab/learner-lab-demo/README.md).

[Watch the 43-second demonstration](https://github.com/hdog27/Cloudx-CTF/blob/main/ric-disposable-cyberlab/docs/media/cloudx-permissions-demo.mp4): the grader intentionally withholds reflection points to demonstrate partial-credit assessment. A separate test achieved 100/100.

## 8. Clean up and verify

The template schedules **EC2 instance termination**, not whole-stack deletion. Select your **Cloudx-CTF stack → Delete**, confirm it reaches `DELETE_COMPLETE`, then check that no relevant EC2 instances, EBS volumes, public IPv4 allocations, or networking resources remain. Verify the training bucket and detached practice security group are also deleted. **Do not delete AWS Academy-managed stacks.**

## Documentation notes

- The screenshots were captured in an actual Learner Lab console session, then annotated to show the intended clicks. The first image's status indicator was changed to red to illustrate the pre-launch state; this is not a separate screenshot of the stopped session.
- Usernames, account identifiers, and unrelated resources have been obscured for safer public sharing.
- Menu text and layout can change as AWS updates its console.
- Learners submit flags to CTFd. Instructors control provisioning, supervised access and cleanup.
