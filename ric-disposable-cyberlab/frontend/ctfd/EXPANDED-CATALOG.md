# Cloudx-CTF expanded challenge catalog

22 additional challenges supplement the original three. Completion routes and student commands are in the [Coach guide](../../learner-lab-demo/COACH-GUIDE.md). Hint costs are 5, 10 and 20 points with sequential unlocks. Instructor reference only; practice flags are not included here.

For the December 12 site, 19 is a fictional, defensive assessment debrief. The hosted task requires no tool execution. The archived catalog entry below is separate instructor material.

## 04 - Private Workspace

**Beginner | Guided exercise**

On the existing EC2 lab, create a separate directory ~/cloudx-practice-04 and a file notes.txt containing nonempty fake training text. Use mode 700 on the directory and 600 on the file. Restrict the directory to owner access and the file to owner read/write. Do not modify the original backup.

**Completion:** Run `cloudx-progress` after completing the task and submit the earned flag on CTFd. Use only the assigned lab and fake data.

**Hints**
- Use mkdir and a shell redirection.
- Directory and file permissions are different.
- Inspect both with ls -ld and ls -l.

**Solution reference:** mkdir -p ~/cloudx-practice-04; chmod 700 ~/cloudx-practice-04; printf '%s\n' 'training notes' > ~/cloudx-practice-04/notes.txt; chmod 600 ~/cloudx-practice-04/notes.txt. Instructor verifies directory mode 700 and file mode 600.

## 05 - Integrity Baseline

**Beginner | Practical Linux exercise**

Create ~/cloudx-practice-05/document.txt with nonempty fake text. Save its original SHA-256 checksum to checksums.txt using sha256sum, then append a line to document.txt so the original checksum no longer matches. Preserve both files. Run `cloudx-start 05` for guidance and `cloudx-progress` for the completion flag. The grader checks the final mismatch; it does not prove the earlier verification command was executed.

**Hints**
- Use sha256sum.
- Save the checksum before changing the file.
- Use sha256sum -c from the directory containing the manifest.

**Solution reference:** mkdir -p ~/cloudx-practice-05; cd ~/cloudx-practice-05; printf '%s\n' 'training document' > document.txt; sha256sum document.txt > checksums.txt; sha256sum -c checksums.txt; printf '%s\n' 'changed' >> document.txt; sha256sum -c checksums.txt. Instructor observes OK followed by FAILED.

## 06 - Protected Backup Restore

**Intermediate | Practical Linux exercise**

Create ~/cloudx-practice-06/app.conf with fake configuration text, copy it to app.conf.bak, protect the backup with mode 600, and save the original checksum as original.sha256. Change app.conf, then restore it from the backup. Run `cloudx-start 06` and `cloudx-progress`. The grader verifies the restored file and backup match the recorded checksum; it does not prove the earlier modification occurred.

**Hints**
- Use cp and chmod on your own files.
- Save the original checksum before changing the original.
- Verify after restoration rather than assuming cp worked.

**Solution reference:** mkdir -p ~/cloudx-practice-06; cd ~/cloudx-practice-06; printf '%s\n' 'mode=training' > app.conf; cp app.conf app.conf.bak; chmod 600 app.conf.bak; sha256sum app.conf > original.sha256; printf '%s\n' 'mode=changed' > app.conf; cp app.conf.bak app.conf; sha256sum -c original.sha256. Instructor verifies OK and backup mode 600.

## 07 - Linux Log Triage

**Intermediate | Practical Linux exercise**

Read the supplied ~/cloudx-practice-07/auth.log. Write the number of failed logins for demo (digits only) to count.txt and the matching original log lines to failures.txt in the same directory. Use `cloudx-start 07` for guidance and `cloudx-progress` for the flag. Explain to yourself why failed attempts do not prove compromise.

**Hints**
- grep can filter matching lines.
- grep -c counts matching lines.
- Separate observations from conclusions.

**Solution reference:** cd ~/cloudx-practice-07; grep 'login failure demo' auth.log > failures.txt; grep -c 'login failure demo' auth.log > count.txt

## 08 - Least Privilege File Review

**Intermediate | Guided exercise**

Create ~/cloudx-practice-08 containing public.txt (fake public notice) and private.txt (fake private note). Make the directory traversable but not writable by other users, public.txt readable by others and private.txt owner-only. The automatic grader checks observer access. Use nonempty fake text and modes 755 for the directory, 644 for public.txt and 600 for private.txt.

**Completion:** Run `cloudx-progress` after completing the task and submit the earned flag on CTFd. Use only the assigned lab and fake data.

**Hints**
- A directory needs execute permission for traversal.
- Use 755 on the practice directory and choose separate file modes.
- The instructor can independently check read access as observer.

**Solution reference:** Set directory 755, public.txt 644, private.txt 600. Instructor uses runuser -u observer -- test -r /home/learner/cloudx-practice-08/public.txt and the equivalent private.txt check; public succeeds and private fails.

## 09 - Metadata Security Review

**Beginner | Guided exercise**

Inspect the assigned EC2 instance metadata options in the AWS console. Record whether HttpTokens is required and explain the security purpose of IMDSv2. Read-only: do not change settings or query instance credentials.

**Completion:** After performing the exercise, run `cloudx-check 09` in the learner shell and submit the returned flag. This checks knowledge, not proof of live task execution.

**Hints**
- Find the assigned instance using CloudFormation Outputs.
- Inspect instance metadata options.
- Look for required tokens.

**Solution reference:** HttpTokens should be required; session-oriented metadata access reduces certain metadata abuse risks. Verify actual state in the console.

## 10 - Encrypted Storage Review

**Beginner | Guided exercise**

Inspect the assigned instance root EBS volume. Record encryption, volume type, size and delete-on-termination setting. Explain what each control contributes to security or cost. Do not modify the volume.

**Completion:** After performing the exercise, run `cloudx-check 10` in the learner shell and submit the returned flag. This checks knowledge, not proof of live task execution.

**Hints**
- EC2 Storage identifies the attached root volume.
- Inspect the volume details and root device mapping.
- Encryption and deletion are separate settings.

**Solution reference:** Expected design: encrypted gp3, 8 GiB, delete on termination enabled. Confirm actual values; encryption protects stored data and deletion avoids retained root-volume charges.

## 11 - Network Boundary Mapping

**Intermediate | Guided exercise**

Using the assigned stack's Resources, draw the VPC, public subnet, route table, internet gateway and EC2 security group. Explain the route to the internet and how the instructor SSH rule limits inbound access. Read-only; no network changes.

**Completion:** After performing the exercise, run `cloudx-check 11` in the learner shell and submit the returned flag. This checks knowledge, not proof of live task execution.

**Hints**
- Start with the VPC and subnet.
- Find the route table association and default route.
- The security group controls access independently of routing.

**Solution reference:** Expected VPC 10.72.0.0/16, subnet 10.72.1.0/24, default route through IGW, SSH from instructor-approved /32. Verify actual settings and do not disclose the actual public source address.

## 12 - Expiration and Cleanup Audit

**Intermediate | Guided exercise**

Ask the instructor to inspect the existing expiration timer and compare the CloudFormation resource list with the EC2 instance lifecycle. Identify resources that can remain after termination and produce a cleanup checklist. Do not terminate or delete resources while another exercise is in progress.

**Completion:** After performing the exercise, run `cloudx-check 12` in the learner shell and submit the returned flag. This checks knowledge, not proof of live task execution.

**Hints**
- Inspect cloudx-expire.timer on the instance.
- EC2 termination does not delete the stack.
- Use stack Resources to identify all owned resources.

**Solution reference:** Instructor runs sudo systemctl status cloudx-expire.timer. List stack networking and optional training resources that can remain; schedule stack deletion after all exercises and verify DELETE_COMPLETE.

## 13 - Session Cost Investigation

**Beginner | Guided exercise**

Use the actual assigned stack resource types and the repository cost analysis to estimate a 90-minute and 180-minute session. Record the assumptions and at least two excluded costs. Do not launch additional resources.

**Completion:** After performing the exercise, run `cloudx-check 13` in the learner shell and submit the returned flag. This checks knowledge, not proof of live task execution.

**Hints**
- Separate EC2, EBS and public IPv4.
- Multiply hourly rates by session length.
- EBS monthly rates require conversion; estimates are not invoices.

**Solution reference:** Using documented baseline rates: about $0.02442 for 90 minutes and $0.04883 for 180 minutes; exclude traffic, surplus CPU credits, support and hosting. Confirm rates before making budget commitments.

## 14 - S3 Public Access Review

**Intermediate | Guided exercise**

Requires optional AWS module. Review only the empty training bucket listed in TrainingBackupBucketName. Verify all four public access blocks and explain why public access should remain blocked. Do not upload objects or change controls.

**Completion:** After performing the exercise, run `cloudx-check 14` in the learner shell and submit the returned flag. This checks knowledge, not proof of live task execution.

**Hints**
- Find the bucket in stack Outputs.
- Inspect Permissions and Block Public Access.
- All four settings should be enabled.

**Solution reference:** Confirm BlockPublicAcls, IgnorePublicAcls, BlockPublicPolicy and RestrictPublicBuckets are true. Explain the protection; no objects or public access required.

## 15 - Backup Recovery Design

**Intermediate | Guided exercise**

Requires optional AWS module. Inspect training bucket encryption, ownership and versioning. Explain how encryption, ownership controls and versioning address distinct risks, and what versioning can cost if real objects are retained. Read-only; leave the bucket empty.

**Completion:** After performing the exercise, run `cloudx-check 15` in the learner shell and submit the returned flag. This checks knowledge, not proof of live task execution.

**Hints**
- Use S3 Properties and Permissions.
- Versioning is not encryption.
- Retained versions can consume storage.

**Solution reference:** Verify actual settings. Expected encryption AES256 and BucketOwnerEnforced; versioning depends on whether challenge 03 has been completed. Explain recovery benefit and storage costs.

## 16 - Configuration Drift Review

**Hard | Guided exercise**

Requires optional AWS module and completed challenge 03. Compare the declared template baseline with the current detached training group and bucket versioning. Identify intended differences, explain why remediation differs from baseline, and propose how an instructor would version the corrected infrastructure. Do not update the stack.

**Completion:** After performing the exercise, run `cloudx-check 16` in the learner shell and submit the returned flag. This checks knowledge, not proof of live task execution.

**Hints**
- Read cloudx-demo.yaml.
- Compare the group CIDR and versioning.
- Intentional exercise drift is different from unexpected production drift.

**Solution reference:** Template baseline group 10.72.0.0/16 and versioning not enabled; expected repaired group 10.72.1.0/24 and Enabled versioning. Instructor reviews actual evidence and proposed version-controlled template correction.

## 17 - IAM Policy Review

**Intermediate | Evidence analysis**

Offline synthetic exercise. Review these two fictional permissions: (A) s3:GetObject on arn:aws:s3:::training-bucket/reports/*; (B) s3:* on *. A learner only needs to read reports. Choose the better policy and explain the scope and remaining assumptions. Do not create real IAM identities or policies.

**Completion:** After performing the exercise, run `cloudx-check 17` in the learner shell and submit the returned flag. This checks knowledge, not proof of live task execution.

**Hints**
- Compare allowed actions.
- Compare resource scope.
- A narrowly scoped policy still needs an authorized principal.

**Solution reference:** A is narrower in action and resource. Confirm bucket/object policy, identity, and any additional permissions required in a real authorized environment.

## 18 - AWS Security Findings Triage

**Intermediate | Evidence analysis**

Review three fictional AWS security findings: [A] an empty training bucket has all public-access blocks enabled; [B] a fictional backup bucket allows public reads; [C] a detached training security group permits SSH from a wider private CIDR than intended. Rank the findings, propose remediation, and specify the evidence needed to verify each fix. This is a self-contained tabletop exercise using the supplied fictional evidence.

**Completion:** After performing the exercise, run `cloudx-check 18` in the learner shell and submit the returned flag. This checks knowledge, not proof of live task execution.

**Hints**
- Differentiate a real exposure from a protected resource.
- Consider whether the security group is attached to a workload.
- Validate the actual resource state after remediation; don't infer compromise from a configuration finding.

**Solution reference:** B is the immediate exposure concern because public reads are allowed. C is a defense-in-depth finding requiring scope correction, but it is detached and not attached to a workload. A is a passing control. Explain assumptions, recommend blocking public access and verifying effective permissions. This is a synthetic evidence exercise.

## 19 - Pacu EC2 Reconnaissance

**Hard | Hands-on AWS reconnaissance | Instructor-supervised**

Pacu is installed automatically on the temporary Cloudx-CTF EC2 instance. Use it to perform a read-only inventory of the authorized AWS Academy Learner Lab account, then identify the resources belonging to the Cloudx-CTF stack.

**Instructor setup:** Confirm the active Learner Lab is the authorized Cloudx-CTF sandbox. Pacu does not receive credentials automatically. The instructor runs Pacu as `ec2-user`, creates a session, and enters the temporary AWS Academy Access Key ID, Secret Access Key, and Session Token using Pacu's interactive `set_keys` prompt. Never put credentials in commands, screenshots, or files.

**Exercise commands:**
```text
pacu
set_keys
set_regions us-east-1
list
help ec2__enum
run ec2__enum --regions us-east-1 --instances --security-groups --subnets --vpcs
data EC2
```

Identify the Cloudx-CTF EC2 instance, VPC, subnet, and instructor security group. Compare their IDs and tags with the assigned CloudFormation stack's Resources and Outputs. Record any AccessDenied results and explain why denied enumeration does not prove a resource is absent.

**Safety boundary:** Run only the documented read-only `ec2__enum` module. Pacu contains modules capable of modifying AWS resources; do not run privilege-escalation, persistence, IAM modification, data-access, exfiltration, or destructive modules. Learner Lab credentials are not restricted to this CloudFormation stack; enumeration may show other EC2 resources in the active Learner Lab account. The instructor must confirm the account scope and supervise the exercise. Pacu stores session credentials locally on the temporary EC2 host. Delete the complete CloudFormation stack after the exercise.

**Completion:** After performing the exercise, run `cloudx-check 19` in the learner shell and submit the returned flag. This checks knowledge, not proof of live task execution.

**Hints**
- First verify Pacu installation with `sudo cloudx-pacu-status`; run the tool as the instructor's `ec2-user` account.
- Use the temporary credentials from the active Learner Lab AWS Details panel with Pacu's interactive `set_keys` command. Never paste them into a shell command.
- The `ec2__enum` module supports explicit `--instances`, `--security-groups`, `--subnets`, and `--vpcs` options. Restrict the region to `us-east-1` and use `data EC2` to review collected information.

**Solution reference:** As instructor, verify Pacu with sudo cloudx-pacu-status. In the authorized Learner Lab, start Pacu, create a session, use set_keys to enter temporary AWS Academy credentials interactively, and set_regions us-east-1. Run only `ec2__enum` with the explicit instance, security-group, subnet and VPC options. Use `data EC2` to inspect the read-only inventory. Identify Cloudx-CTF resources by their Project tags and compare their IDs with CloudFormation. Do not run any other Pacu modules. Explain that credentials are account-scoped to the Learner Lab rather than the individual stack and that AccessDenied is not proof of absence.

## 20 - Cloud Incident Evidence and Handover

**Hard | Evidence analysis**

Offline capstone scenario: a fictional backup was publicly readable for an unknown period; public access has now been blocked, but audit evidence is incomplete. Write a short incident report separating confirmed facts, unknowns, remediation verification, evidence preservation and next steps. Explain how a temporary lab can be safely cleaned up after authorized evidence retention.

**Completion:** After performing the exercise, run `cloudx-check 20` in the learner shell and submit the returned flag. This checks knowledge, not proof of live task execution.

**Hints**
- Do not equate public readability with proven data theft.
- Preserve evidence before deleting temporary resources.
- Include a verification and ownership handoff.

**Solution reference:** Confirm public exposure and mitigation only; unknown access history and data impact remain unknown. Preserve authorized redacted logs/configuration, verify effective access controls, assign an owner, and document teardown. Instructor assesses accuracy and reasoning.

## 21 - Secure SSH Configuration Review

**Intermediate | Practical Linux exercise**

Create ~/cloudx-practice-21/sshd_config containing the two directives PermitRootLogin no and PasswordAuthentication no, each on its own line. This is a practice file, not the live SSH configuration. Restrict the file to mode 600.

**Completion:** Run `cloudx-start 21` for guidance. Complete the task, then run `cloudx-progress` to see the earned flag and submit it on CTFd.

**Hints**
- Use a text editor or printf to create the practice file.
- Use chmod to protect the practice configuration.
- The grader checks both directives and mode 600.

**Solution reference:** mkdir -p ~/cloudx-practice-21; printf '%s\n' 'PermitRootLogin no' 'PasswordAuthentication no' > ~/cloudx-practice-21/sshd_config; chmod 600 ~/cloudx-practice-21/sshd_config

## 22 - Sensitive File Inventory

**Intermediate | Practical Linux exercise**

Inspect the supplied files in /opt/cloudx/fixtures/22. Create ~/cloudx-practice-22/inventory.txt listing the basenames of the two world-readable .conf files, one per line. Do not change the supplied files.

**Completion:** Run `cloudx-start 22` for guidance. Complete the task, then run `cloudx-progress` to see the earned flag and submit it on CTFd.

**Hints**
- Use find and ls to examine file modes.
- Look for files with read permission for other users.
- Only include .conf files that are readable by other users.

**Solution reference:** mkdir -p ~/cloudx-practice-22; find /opt/cloudx/fixtures/22 -type f -name '*.conf' -perm -004 -printf '%f\n' | sort > ~/cloudx-practice-22/inventory.txt

## 23 - Log Evidence Extraction

**Intermediate | Practical Linux exercise**

Use the supplied /opt/cloudx/fixtures/23/events.log to create ~/cloudx-practice-23/denied.log containing only the original lines with status DENIED, in their original order.

**Completion:** Run `cloudx-start 23` for guidance. Complete the task, then run `cloudx-progress` to see the earned flag and submit it on CTFd.

**Hints**
- Use grep to select matching lines.
- Redirect output to your own evidence file.
- Do not include allowed events or modify the original log.

**Solution reference:** mkdir -p ~/cloudx-practice-23; grep ' DENIED ' /opt/cloudx/fixtures/23/events.log > ~/cloudx-practice-23/denied.log

## 24 - File Integrity Verification

**Intermediate | Practical Linux exercise**

Compare the two files in /opt/cloudx/fixtures/24 with the trusted SHA-256 manifest in that directory. Create ~/cloudx-practice-24/changed.txt containing only the basename of the file that fails verification.

**Completion:** Run `cloudx-start 24` for guidance. Complete the task, then run `cloudx-progress` to see the earned flag and submit it on CTFd.

**Hints**
- Use sha256sum -c to verify a manifest.
- Run verification from the directory holding the files.
- Record the filename that reports FAILED.

**Solution reference:** mkdir -p ~/cloudx-practice-24; cd /opt/cloudx/fixtures/24; sha256sum -c trusted.sha256; printf '%s\n' settings.conf > ~/cloudx-practice-24/changed.txt

## 25 - Secure Evidence Archive

**Intermediate | Practical Linux exercise**

Create ~/cloudx-practice-25/evidence.tar.gz containing exactly the supplied report.txt and events.log from /opt/cloudx/fixtures/25, at the archive root. Protect the archive with mode 600. Do not alter the source files.

**Completion:** Run `cloudx-start 25` for guidance. Complete the task, then run `cloudx-progress` to see the earned flag and submit it on CTFd.

**Hints**
- Use tar to create a compressed archive.
- Use tar -tzf to inspect the member names.
- Use chmod to restrict access to the archive.

**Solution reference:** mkdir -p ~/cloudx-practice-25; tar -czf ~/cloudx-practice-25/evidence.tar.gz -C /opt/cloudx/fixtures/25 report.txt events.log; chmod 600 ~/cloudx-practice-25/evidence.tar.gz
