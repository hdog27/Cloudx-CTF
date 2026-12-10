# Getting Started — Cloudx-CTF

[Cloudx-CTF website](https://ctf.hmax.space) · [Challenges](https://ctf.hmax.space/challenges) · [Online Getting Started](https://ctf.hmax.space/getting-started) · [Project README](../../README.md)

## Choose your path

| I am a… | Start here |
| --- | --- |
| Student with an assigned lab | [Student quick start](#student-quick-start). Skip AWS provisioning entirely. |
| Instructor or authorized independent lab operator | [Step 0 — Obtain AWS access](#0-obtain-aws-access), then follow the illustrated deployment guide. |

## Student quick start

1. Open [Cloudx-CTF](https://ctf.hmax.space) and sign in or register if registration is enabled.
2. Open [Challenges](https://ctf.hmax.space/challenges), choose your assigned challenge, and read its mission, objectives and hints.
3. Obtain your assigned lab's access instructions from the instructor. For the current supervised Linux pilot, the instructor controls the SSH connection and provides access to the learner shell. Do not request or share the instructor's privileged EC2 key, AWS console credentials or CTFd token.
4. Complete the exercise only in the assigned environment. If you are stuck, use the challenge hints.
5. Ask the instructor to run the appropriate grader or review your findings. After approval, enter the instructor-issued completion code on the challenge page.
6. Tell the instructor when you have finished so the assigned lab can be reset or removed.

New to SSH or Linux? Read the [Linux terminal quick reference](#linux-terminal-quick-reference-student) immediately below.

**Already assigned a lab?** Use the terminal reference below; skip the instructor deployment guide. The current pilot does not automatically provision labs or award website points from grader results. Shared completion codes are intended only for supervised use. Students without a lab should contact their instructor.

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

### Submit your explanation

From the learner shell, create the reflection file with your own explanation (replace the quoted example text):

```bash
printf '%s\n' 'Describe the weakness, what you changed, and how you would verify legitimate access.' > ~/reflection.txt
cat ~/reflection.txt
wc -m ~/reflection.txt
```

Use at least 40 characters of meaningful explanation after trimming whitespace. The automated grader checks the length, not the accuracy; the instructor reviews the content. The example is a prompt, not an acceptable completed reflection.

### Instructor: assess and approve

After the learner finishes, return to the instructor shell with `exit` (from the learner shell only). Run:

```bash
sudo cloudx-grade
sudo cat /var/lib/cloudx-ctf/reports/latest-report.json
```

Review the score and failed criteria. Return to the learner shell if changes are required. Issue the CTFd completion code only after the learner meets the requirements and you review their explanation. The simulated flag inside the backup is not that code.

For a fresh supervised attempt, use `sudo cloudx-reset` in the instructor shell. This resets permissions and removes the previous reflection; the EC2 expiry timer continues running. Do not give learners your privileged SSH key or administrator credentials.

## Instructor deployment guide

These 11 annotated screenshots walk through deployment in AWS Academy Learner Lab (not Cloud Foundations Sandbox).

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
- Free Tier eligibility does not guarantee a zero-cost deployment or access to every service. Review the [Cloudx cost estimate](../docs/cost-analysis.md).
- Open the [AWS Management Console](https://console.aws.amazon.com/), select us-east-1, and create or select an EC2 key pair that you control. Keep its private key securely. Skip Learner Lab Steps 1–2 and continue at [Step 3](#3-find-cloudformation); replace the Learner Lab PEM download in Step 6 with your own matching EC2 key. Verify account compatibility before relying on this route.

## 1. Open AWS Academy Learner Lab and start your session

In AWS Academy, open your course's **Modules → AWS Academy Learner Lab → Launch AWS Academy Learner Lab**. Click **Start Lab** (the red indicator in the first screenshot illustrates the initial, not-running state). Make sure the session begins.

![AWS Academy Learner Lab, with Start Lab highlighted](screenshots/01-start-learner-lab.webp)

## 2. Open the AWS Console

Once the indicator next to **AWS** turns **green**, click the **AWS** link. It opens the AWS Management Console in a new browser tab.

![Running Learner Lab and highlighted AWS link](screenshots/02-open-aws-console.webp)

## 3. Find CloudFormation

In the AWS Management Console, select the **US East (N. Virginia) / us-east-1** Region. Type **CloudFormation** into the top search box and click the CloudFormation service result.

![AWS Console search for CloudFormation](screenshots/03-find-cloudformation.webp)

## 4. Create a stack

Select **Stacks** in the CloudFormation sidebar. Existing AWS Academy-managed stacks may appear here: do **not** delete or modify them.

Click **Create stack → With new resources (standard)**. Do **not** choose the existing-resources import option.

![CloudFormation Stacks view showing Create stack button](screenshots/04-create-stack.webp)

![Create stack dropdown showing With new resources (standard)](screenshots/05-new-resources.webp)

## 5. Upload the Cloudx-CTF template

1. Under **Prerequisite - Prepare template**, select **Choose an existing template**. Under **Specify template → Template source**, select **Upload a template file**.

   ![Create stack form showing existing template and upload template file selections](screenshots/06-choose-template.webp)

2. From the Cloudx-CTF repository, open [cloudx-demo.yaml](cloudx-demo.yaml). Click the **download** icon beside **Raw** in the file toolbar to save `cloudx-demo.yaml` locally.

   ![GitHub source file and its Raw/download controls](screenshots/07-download-yaml.webp)

3. Back in CloudFormation, click **Choose file** and select your downloaded `cloudx-demo.yaml`. When selected, the template filename appears and CloudFormation generates an S3 URL.

   ![Uploaded cloudx-demo.yaml file selected in CloudFormation](screenshots/08-upload-complete.webp)

4. Click **Next** to continue to **Specify stack details**. **Do not submit the deployment until you verify your SSH key and source IP below.**

## 6. Configure stack parameters

- **Stack name:** `cloudx-ctf-demo`
- **AllowedSshCidr:** your current public IPv4 address followed by `/32`. Find it on your local computer using `curl -4 https://checkip.amazonaws.com`. This is your SSH *client's* IP, not the terminal address shown inside Vocareum. If using a VPN, use the egress IP you will connect through, and avoid rotating the endpoint.
- **ExistingKeyPair:** select an EC2 key pair for which you actually have the matching private key; `vockey` is only a default, **not** a guarantee that the key is available.
- **EnableAwsSecurityChallenge:** leave at `true` (the default) to deploy all AWS resources needed for challenges 03 and 14–16. Only select `false` if your account cannot create the training security group or S3 bucket; those challenges will then be unavailable. See [AWS module guide](AWS-SECURITY-MODULE.md).
- **InstanceSize:** `t3.micro`
- **RuntimeMinutes:** `90` by default; select 30–180 minutes within your remaining lab session and budget.

Leave AmazonLinuxAmi and optional stack configuration at the defaults unless your instructor specifies otherwise. Check the summary and IAM notices before submitting.

![CloudFormation Specify stack details parameters, with SSH address redacted](screenshots/09-stack-parameters.webp)

> Confirm that you can obtain the private SSH key matching the selected EC2 key pair **before** submitting the stack. In AWS Academy Learner Lab, click **AWS Details → SSH key → Download PEM**. In a personal or organization account, use your own matching EC2 private key instead. Save the file privately on your computer; do **not** choose the PPK file for macOS Terminal, and never publish the private key.

![AWS Learner Lab AWS Details showing the Download PEM button](screenshots/10-download-pem.webp)

## 7. Verify deployment and SSH access

After you click **Submit** on **Review and create**, CloudFormation shows `CREATE_IN_PROGRESS`. **Wait for the stack to reach `CREATE_COMPLETE`** before trying SSH. Refresh the Stacks/Events view as needed. If the stack fails, check the **Events** tab for the first `CREATE_FAILED` reason. Do not delete or modify AWS Academy-managed stacks.

Take a screenshot of `CREATE_COMPLETE` to document the result. Open the Cloudx-CTF stack's **Outputs** tab and find the `PublicIP` row. Copy this IP address, then in **EC2 → Instances** confirm the instance is still running.

![CloudFormation CREATE_COMPLETE and Outputs tab, with the public IP redacted](screenshots/11-create-complete-outputs.webp)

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

When READY appears, verify the Pacu installation:

```bash
sudo cloudx-pacu-status
cat /opt/cloudx-pacu/README.txt
```

Pacu is installed on this temporary EC2 instance, not on your personal computer. It is instructor-operated and requires temporary AWS Academy credentials entered interactively. Follow the [Pacu guide](PACU-GUIDE.md); do not run other Pacu modules beyond the documented read-only EC2 inventory exercise.

When READY appears, run `sudo cloudx-grade` for the initial challenge 01 score. Then enter the learner shell:

```bash
sudo su - learner
cat ~/README-LAB.txt
```

Follow the lab instructions to correct the permissions, provide a learner reflection, and return to the instructor shell with `exit` before re-running the grader. See the [full demo walkthrough](README.md) for the example commands and report location.

[Watch the 43-second demonstration](../docs/media/cloudx-permissions-demo.mp4): the grader intentionally withholds reflection points to demonstrate partial-credit assessment. A separate test achieved 100/100.

## 8. Clean up and verify

The template schedules **EC2 instance termination**, not whole-stack deletion. Select your **Cloudx-CTF stack → Delete**, confirm it reaches `DELETE_COMPLETE`, then check that no relevant EC2 instances, EBS volumes, public IPv4 allocations, or networking resources remain. Verify the training bucket and detached practice security group are also deleted. **Do not delete AWS Academy-managed stacks.**

## Documentation notes

- The screenshots were captured in an actual Learner Lab console session, then annotated to show the intended clicks. The first image's status indicator was changed to red to illustrate the pre-launch state; this is not a separate screenshot of the stopped session.
- Usernames, account identifiers, and unrelated resources have been obscured for safer public sharing.
- Menu text and layout can change as AWS updates its console.
- The live CTFd portal provides guided challenges and hints. Lab deployment, assessment and completion approval remain instructor-operated; automated website-to-AWS integration is not yet implemented.
