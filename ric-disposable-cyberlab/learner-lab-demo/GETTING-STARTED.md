# Getting Started — Deploy Cloudx-CTF in AWS Academy Learner Lab

A visual guide for deploying the **instructor-controlled Cloudx-CTF lab**. The walkthrough uses **AWS Academy Learner Lab**, not the separate Cloud Foundations Sandbox.

> **Start here:** Follow the 11 annotated screenshots below to deploy the lab. The original Linux exercise was successfully deployed and graded in AWS Academy Learner Lab. The optional AWS-native module still needs live validation.
>
> **Website:** [Cloudx-CTF](https://ctf.hmax.space) · [Challenges](https://ctf.hmax.space/challenges) · [Online Getting Started](https://ctf.hmax.space/getting-started) · [Project README](../../README.md)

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
- **EnableAwsSecurityChallenge:** `false` for the verified Linux lab; `true` to try the optional AWS-native exercise (not yet live-tested). See [AWS module guide](AWS-SECURITY-MODULE.md).
- **InstanceSize:** `t3.micro`
- **RuntimeMinutes:** `90` by default; select 30–180 minutes within your remaining lab session and budget.

Leave AmazonLinuxAmi and optional stack configuration at the defaults unless your instructor specifies otherwise. Check the summary and IAM notices before submitting.

![CloudFormation Specify stack details parameters, with SSH address redacted](screenshots/09-stack-parameters.webp)

> Confirm that you can obtain the private SSH key matching the selected EC2 key pair **before** submitting the stack. In AWS Academy Learner Lab, click **AWS Details → SSH key → Download PEM**. Save the file privately on your computer; do **not** choose the PPK file for macOS Terminal, and never publish the private key.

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

Once connected:

```bash
cat /home/learner/README-LAB.txt
sudo cloudx-grade
```

Follow the lab instructions to correct the permissions, provide a learner reflection, and re-run the grader. See the [full demo walkthrough](README.md) for the example commands and report location.

[Watch the 43-second demonstration](../docs/media/cloudx-permissions-demo.mp4): the grader intentionally withholds reflection points to demonstrate partial-credit assessment. A separate test achieved 100/100.

## 8. Clean up and verify

The template schedules **EC2 instance termination**, not whole-stack deletion. Select your **Cloudx-CTF stack → Delete**, confirm it reaches `DELETE_COMPLETE`, then check that no relevant EC2 instances, EBS volumes, public IPv4 allocations, or networking resources remain. If you enabled the optional AWS module, verify its empty training bucket and detached practice security group are also deleted. **Do not delete AWS Academy-managed stacks.**

## Documentation notes

- The screenshots were captured in an actual Learner Lab console session, then annotated to show the intended clicks. The first image's status indicator was changed to red to illustrate the pre-launch state; this is not a separate screenshot of the stopped session.
- Usernames, account identifiers, and unrelated resources have been obscured for safer public sharing.
- Menu text and layout can change as AWS updates its console.
- The live CTFd portal provides guided challenges and hints. Lab deployment, assessment and completion approval remain instructor-operated; automated website-to-AWS integration is not yet implemented.
