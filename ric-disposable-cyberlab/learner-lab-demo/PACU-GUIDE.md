# Pacu on the Cloudx-CTF lab

Pacu is installed automatically on the temporary Amazon Linux 2023 EC2 instance in an isolated Python virtual environment. It is not installed on the student's personal computer or the permanent Proxmox/CTFd server.

## Verify installation

SSH to the Cloudx-CTF EC2 instance as `ec2-user`, wait for cloud-init, then run:

```bash
sudo cloudx-pacu-status
cat /opt/cloudx-pacu/README.txt
pacu --help
```

Pacu installation logs are at `/var/log/cloudx-pacu-install.log`. If installation failed, record the error and do not assume Pacu is available.

## Credentials

Pacu does not receive AWS credentials from an EC2 instance role. The Cloudx-CTF template intentionally creates no IAM role.

For the supervised exercise, the instructor obtains the temporary **Access Key ID**, **Secret Access Key**, and **Session Token** from the active AWS Academy Learner Lab **AWS Details** panel. These credentials expire with the Learner Lab session.

Run Pacu as the instructor's `ec2-user` account. Start a new Pacu session and use the interactive `set_keys` prompt to enter the three temporary values. Do not put credentials in a shell command, environment file, script, screenshot, repository, or CTFd challenge. Pacu stores session credentials in its local session database; use only the disposable Cloudx-CTF host and delete the complete CloudFormation stack after the exercise.

**Important scope limitation:** Learner Lab credentials are not automatically restricted to the Cloudx-CTF CloudFormation stack. Pacu's EC2 enumeration module can list EC2 resources visible across the active Learner Lab account in the selected region. Only use a dedicated, authorized Learner Lab account/session. Do not point Pacu at a personal, employer, institutional, or third-party AWS account.

## Approved hands-on exercise: read-only EC2 inventory

This first integration deliberately uses one read-only Pacu module. The module enumerates EC2 instances, security groups, subnets, and VPCs; it does not change them.

1. Confirm the active Learner Lab session belongs to the authorized Cloudx-CTF exercise.
2. Start Pacu:

   ```bash
   pacu
   ```

3. Create a new session when prompted, then enter:

   ```text
   set_keys
   set_regions us-east-1
   list
   help ec2__enum
   run ec2__enum --regions us-east-1 --instances --security-groups --subnets --vpcs
   data EC2
   ```

4. Identify the resources tagged for Cloudx-CTF and compare the instance, VPC, subnet, and instructor security-group IDs with the CloudFormation stack's Resources and Outputs.
5. Record the resources found, the region, the account identity shown by Pacu, and any AccessDenied responses. Do not interpret an AccessDenied result as evidence that a resource does not exist.
6. Exit Pacu with `exit`.

The EC2 enumeration module may return unrelated EC2 resources visible in the Learner Lab account. Filter your analysis to the resources created by the Cloudx-CTF stack. The instructor should review the account scope before running the module.

## Strict safety boundary

Pacu is an AWS exploitation framework and includes modules that can modify resources or perform offensive actions. For this Cloudx-CTF pilot:

- Run only the documented `ec2__enum` read-only module.
- Do not run privilege-escalation, persistence, IAM modification, credential, data-access, exfiltration, or destructive modules.
- Do not attach the detached training security group to a workload.
- Do not run Pacu against accounts or resources outside the authorized Learner Lab.
- The instructor operates the Pacu session; do not share the `ec2-user` shell or Pacu credential database with untrusted learners.

## What is and is not automated

CloudFormation installs Pacu and verifies that its CLI starts. It does **not** provision AWS credentials, execute Pacu modules automatically, or send Pacu results to CTFd. The instructor and student review the read-only output and the instructor issues the CTFd completion code.

Pacu's official project and installation documentation:

- https://github.com/RhinoSecurityLabs/pacu
- https://github.com/RhinoSecurityLabs/pacu/wiki/Installation
- https://github.com/RhinoSecurityLabs/pacu/wiki/Detailed-Usage-Guide
