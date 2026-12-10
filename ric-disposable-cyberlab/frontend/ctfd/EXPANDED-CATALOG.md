# Cloudx-CTF expanded challenge catalog

17 additional exercises supplement the three existing challenges, for 20 total catalog entries. The CloudFormation template deploys the AWS security resources needed for challenges 03 and 14–16 by default. Completion is instructor-assessed. See [hint policy](HINT-POLICY.md) for point deductions. ScoutSuite and Pacu activities use synthetic report-analysis/tabletop scenarios.

Linux exercises run as learner on the assigned lab host; the template supplies the synthetic auth.log for challenge 07, while students create files that are part of challenges 04–06 and 08. AWS exercises use resources provisioned by the same stack. Challenges 17–20 are self-contained offline analysis exercises in CTFd. No completion codes are included here.

## 04 - Private Workspace

**Beginner · Linux Security**

**Beginner | Guided exercise**

On the existing EC2 lab, create a separate directory ~/cloudx-practice-04 and a file notes.txt containing only fake training text. Restrict the directory to owner access and the file to owner read/write. Do not modify the original backup.

**Completion:** Show your results and explain your reasoning to the instructor. The instructor checks the published acceptance criteria and issues the completion code. Use only the assigned environment and fake data.

**Hints**
- Use mkdir and a shell redirection.
- Directory and file permissions are different.
- Inspect both with ls -ld and ls -l.

**Instructor acceptance / solution:** mkdir -p ~/cloudx-practice-04; chmod 700 ~/cloudx-practice-04; printf '%s\n' 'training notes' > ~/cloudx-practice-04/notes.txt; chmod 600 ~/cloudx-practice-04/notes.txt. Instructor verifies directory mode 700 and file mode 600.

## 05 - Integrity Baseline

**Beginner · Linux Security**

**Beginner | Guided exercise**

Create ~/cloudx-practice-05/document.txt containing fake text. Produce a SHA-256 checksum manifest, verify it, append a line to the document, and show that verification detects the change. Explain why a hash alone does not authenticate the source.

**Completion:** Show your results and explain your reasoning to the instructor. The instructor checks the published acceptance criteria and issues the completion code. Use only the assigned environment and fake data.

**Hints**
- Use sha256sum.
- Save the checksum before changing the file.
- Use sha256sum -c from the directory containing the manifest.

**Instructor acceptance / solution:** mkdir -p ~/cloudx-practice-05; cd ~/cloudx-practice-05; printf '%s\n' 'training document' > document.txt; sha256sum document.txt > checksums.txt; sha256sum -c checksums.txt; printf '%s\n' 'changed' >> document.txt; sha256sum -c checksums.txt. Instructor observes OK followed by FAILED.

## 06 - Protected Backup Restore

**Intermediate · Linux Security**

**Intermediate | Guided exercise**

In ~/cloudx-practice-06, create a fake configuration file, make an owner-only backup, record its checksum, deliberately replace the original with different fake text, then restore and verify the original checksum. Do not touch any system or existing challenge file.

**Completion:** Show your results and explain your reasoning to the instructor. The instructor checks the published acceptance criteria and issues the completion code. Use only the assigned environment and fake data.

**Hints**
- Use cp and chmod on your own files.
- Save the original checksum before changing the original.
- Verify after restoration rather than assuming cp worked.

**Instructor acceptance / solution:** mkdir -p ~/cloudx-practice-06; cd ~/cloudx-practice-06; printf '%s\n' 'mode=training' > app.conf; cp app.conf app.conf.bak; chmod 600 app.conf.bak; sha256sum app.conf > original.sha256; printf '%s\n' 'mode=changed' > app.conf; cp app.conf.bak app.conf; sha256sum -c original.sha256. Instructor verifies OK and backup mode 600.

## 07 - Linux Log Triage

**Intermediate · Linux Security**

**Intermediate | Guided exercise**

In ~/cloudx-practice-07, open the supplied synthetic auth.log (or create it from the following lines if using an older lab):
09:00 login success learner
09:01 login failure demo
09:02 login failure demo
09:03 login success learner
09:04 login failure demo
Count failed logins and identify the affected account. Explain why the log alone does not establish a compromise.

**Completion:** Show your results and explain your reasoning to the instructor. The instructor checks the published acceptance criteria and issues the completion code. Use only the assigned environment and fake data.

**Hints**
- grep can filter matching lines.
- grep -c counts matching lines.
- Separate observations from conclusions.

**Instructor acceptance / solution:** cd ~/cloudx-practice-07; grep 'login failure' auth.log; grep -c 'login failure' auth.log. Expected 3 failures for demo. This synthetic evidence does not prove successful compromise.

## 08 - Least Privilege File Review

**Intermediate · Linux Security**

**Intermediate | Guided exercise**

Create ~/cloudx-practice-08 containing public.txt (fake public notice) and private.txt (fake private note). Make the directory traversable but not writable by other users, public.txt readable by others and private.txt owner-only. Ask the instructor to verify observer access without sharing privileged credentials.

**Completion:** Show your results and explain your reasoning to the instructor. The instructor checks the published acceptance criteria and issues the completion code. Use only the assigned environment and fake data.

**Hints**
- A directory needs execute permission for traversal.
- Use 755 on the practice directory and choose separate file modes.
- The instructor can independently check read access as observer.

**Instructor acceptance / solution:** Set directory 755, public.txt 644, private.txt 600. Instructor uses runuser -u observer -- test -r /home/learner/cloudx-practice-08/public.txt and the equivalent private.txt check; public succeeds and private fails.

## 09 - Metadata Security Review

**Beginner · AWS Security**

**Beginner | Guided exercise**

Inspect the assigned EC2 instance metadata options in the AWS console. Record whether HttpTokens is required and explain the security purpose of IMDSv2. Read-only: do not change settings or query instance credentials.

**Completion:** Show your results and explain your reasoning to the instructor. The instructor checks the published acceptance criteria and issues the completion code. Use only the assigned environment and fake data.

**Hints**
- Find the assigned instance using CloudFormation Outputs.
- Inspect instance metadata options.
- Look for required tokens.

**Instructor acceptance / solution:** HttpTokens should be required; session-oriented metadata access reduces certain metadata abuse risks. Verify actual state in the console.

## 10 - Encrypted Storage Review

**Beginner · AWS Security**

**Beginner | Guided exercise**

Inspect the assigned instance root EBS volume. Record encryption, volume type, size and delete-on-termination setting. Explain what each control contributes to security or cost. Do not modify the volume.

**Completion:** Show your results and explain your reasoning to the instructor. The instructor checks the published acceptance criteria and issues the completion code. Use only the assigned environment and fake data.

**Hints**
- EC2 Storage identifies the attached root volume.
- Inspect the volume details and root device mapping.
- Encryption and deletion are separate settings.

**Instructor acceptance / solution:** Expected design: encrypted gp3, 8 GiB, delete on termination enabled. Confirm actual values; encryption protects stored data and deletion avoids retained root-volume charges.

## 11 - Network Boundary Mapping

**Intermediate · AWS Security**

**Intermediate | Guided exercise**

Using the assigned stack's Resources, draw the VPC, public subnet, route table, internet gateway and EC2 security group. Explain the route to the internet and how the instructor SSH rule limits inbound access. Read-only; no network changes.

**Completion:** Show your results and explain your reasoning to the instructor. The instructor checks the published acceptance criteria and issues the completion code. Use only the assigned environment and fake data.

**Hints**
- Start with the VPC and subnet.
- Find the route table association and default route.
- The security group controls access independently of routing.

**Instructor acceptance / solution:** Expected VPC 10.72.0.0/16, subnet 10.72.1.0/24, default route through IGW, SSH from instructor-approved /32. Verify actual settings and do not disclose the actual public source address.

## 12 - Expiration and Cleanup Audit

**Intermediate · AWS Operations**

**Intermediate | Guided exercise**

Ask the instructor to inspect the existing expiration timer and compare the CloudFormation resource list with the EC2 instance lifecycle. Identify resources that can remain after termination and produce a cleanup checklist. Do not terminate or delete resources while another exercise is in progress.

**Completion:** Show your results and explain your reasoning to the instructor. The instructor checks the published acceptance criteria and issues the completion code. Use only the assigned environment and fake data.

**Hints**
- Inspect cloudx-expire.timer on the instance.
- EC2 termination does not delete the stack.
- Use stack Resources to identify all owned resources.

**Instructor acceptance / solution:** Instructor runs sudo systemctl status cloudx-expire.timer. List stack networking and optional training resources that can remain; schedule stack deletion after all exercises and verify DELETE_COMPLETE.

## 13 - Session Cost Investigation

**Beginner · AWS Operations**

**Beginner | Guided exercise**

Use the actual assigned stack resource types and the repository cost analysis to estimate a 90-minute and 180-minute session. Record the assumptions and at least two excluded costs. Do not launch additional resources.

**Completion:** Show your results and explain your reasoning to the instructor. The instructor checks the published acceptance criteria and issues the completion code. Use only the assigned environment and fake data.

**Hints**
- Separate EC2, EBS and public IPv4.
- Multiply hourly rates by session length.
- EBS monthly rates require conversion; estimates are not invoices.

**Instructor acceptance / solution:** Using documented baseline rates: about $0.02442 for 90 minutes and $0.04883 for 180 minutes; exclude traffic, surplus CPU credits, support and hosting. Confirm rates before making budget commitments.

## 14 - S3 Public Access Review

**Intermediate · AWS Security**

**Intermediate | Guided exercise**

Requires the AWS security resources deployed by the default CloudFormation configuration. Review only the empty training bucket listed in TrainingBackupBucketName. Verify all four public access blocks and explain why public access should remain blocked. Do not upload objects or change controls.

**Completion:** Show your results and explain your reasoning to the instructor. The instructor checks the published acceptance criteria and issues the completion code. Use only the assigned environment and fake data.

**Hints**
- Find the bucket in stack Outputs.
- Inspect Permissions and Block Public Access.
- All four settings should be enabled.

**Instructor acceptance / solution:** Confirm BlockPublicAcls, IgnorePublicAcls, BlockPublicPolicy and RestrictPublicBuckets are true. Explain the protection; no objects or public access required.

## 15 - Backup Recovery Design

**Intermediate · AWS Security**

**Intermediate | Guided exercise**

Requires optional AWS module. Inspect training bucket encryption, ownership and versioning. Explain how encryption, ownership controls and versioning address distinct risks, and what versioning can cost if real objects are retained. Read-only; leave the bucket empty.

**Completion:** Show your results and explain your reasoning to the instructor. The instructor checks the published acceptance criteria and issues the completion code. Use only the assigned environment and fake data.

**Hints**
- Use S3 Properties and Permissions.
- Versioning is not encryption.
- Retained versions can consume storage.

**Instructor acceptance / solution:** Verify actual settings. Expected encryption AES256 and BucketOwnerEnforced; versioning depends on whether challenge 03 has been completed. Explain recovery benefit and storage costs.

## 16 - Configuration Drift Review

**Hard · AWS Operations**

**Hard | Guided exercise**

Requires the AWS security resources deployed by the default CloudFormation configuration and completion of challenge 03. Compare the declared template baseline with the current detached training group and bucket versioning. Identify intended differences, explain why remediation differs from baseline, and propose how an instructor would version the corrected infrastructure. Do not update the stack.

**Completion:** Show your results and explain your reasoning to the instructor. The instructor checks the published acceptance criteria and issues the completion code. Use only the assigned environment and fake data.

**Hints**
- Read cloudx-demo.yaml.
- Compare the group CIDR and versioning.
- Intentional exercise drift is different from unexpected production drift.

**Instructor acceptance / solution:** Template baseline group 10.72.0.0/16 and versioning not enabled; expected repaired group 10.72.1.0/24 and Enabled versioning. Instructor reviews actual evidence and proposed version-controlled template correction.

## 17 - IAM Policy Review

**Intermediate · Cloud Security Analysis**

**Intermediate | Evidence analysis**

Offline synthetic exercise. Review these two fictional permissions: (A) s3:GetObject on arn:aws:s3:::training-bucket/reports/*; (B) s3:* on *. A learner only needs to read reports. Choose the better policy and explain the scope and remaining assumptions. Do not create real IAM identities or policies.

**Completion:** Show your results and explain your reasoning to the instructor. The instructor checks the published acceptance criteria and issues the completion code. Use only the assigned environment and fake data.

**Hints**
- Compare allowed actions.
- Compare resource scope.
- A narrowly scoped policy still needs an authorized principal.

**Instructor acceptance / solution:** A is narrower in action and resource. Confirm bucket/object policy, identity, and any additional permissions required in a real authorized environment.

## 18 - ScoutSuite Findings Triage

**Intermediate · Professional Tools — Report Analysis**

**Intermediate | Evidence analysis**

Offline synthetic findings, simulated ScoutSuite-style findings: [A] empty training bucket has all public blocks enabled; [B] fictional backup bucket allows public reads; [C] detached training group permits SSH from a wider private CIDR than intended. Rank the findings, propose remediation and specify validation evidence. Read the official ScoutSuite project: https://github.com/nccgroup/ScoutSuite. A live scan requires instructor approval and scoped read-only access.

**Completion:** Show your results and explain your reasoning to the instructor. The instructor checks the published acceptance criteria and issues the completion code. Use only the assigned environment and fake data.

**Hints**
- Differentiate a real exposure from a protected resource.
- Consider whether the security group is attached.
- Validate the actual resource after remediation.

**Instructor acceptance / solution:** B is the immediate exposure concern; C is a defense-in-depth finding requiring scope correction; A is a passing control. Explain assumptions, recommend blocking public access and verifying effective permissions. Synthetic exercise, not live tool integration.

## 19 - Pacu Assessment Debrief

**Hard · Professional Tools — Report Analysis**

**Hard | Evidence analysis**

Offline tabletop using fictional authorized assessment observations, simulated Pacu-style assessment observations: a training assessment recorded an overly broad role, an unapproved configuration change, and a denied action. Prepare a defensive incident debrief: identify exposure, evidence to retain, containment, and how to verify least privilege. Read the official project overview: https://github.com/RhinoSecurityLabs/pacu. No live exploitation, credentials or account changes are required.

**Completion:** Show your results and explain your reasoning to the instructor. The instructor checks the published acceptance criteria and issues the completion code. Use only the assigned environment and fake data.

**Hints**
- Distinguish a denied action from a successful change.
- Use audit evidence to establish scope.
- Containment and verification are separate phases.

**Instructor acceptance / solution:** Prioritize the confirmed unauthorized change and overly broad role; preserve relevant audit events, scope affected resources, revoke unauthorized access through approved procedures, restore reviewed configuration, and verify permissions. Do not claim a denied action succeeded. This is a tabletop, not an installed Pacu lab.

## 20 - Cloud Incident Evidence and Handover

**Hard · Cloud Security Analysis**

**Hard | Evidence analysis**

Offline capstone scenario: a fictional backup was publicly readable for an unknown period; public access has now been blocked, but audit evidence is incomplete. Write a short incident report separating confirmed facts, unknowns, remediation verification, evidence preservation and next steps. Explain how a temporary lab can be safely cleaned up after authorized evidence retention.

**Completion:** Show your results and explain your reasoning to the instructor. The instructor checks the published acceptance criteria and issues the completion code. Use only the assigned environment and fake data.

**Hints**
- Do not equate public readability with proven data theft.
- Preserve evidence before deleting temporary resources.
- Include a verification and ownership handoff.

**Instructor acceptance / solution:** Confirm public exposure and mitigation only; unknown access history and data impact remain unknown. Preserve authorized redacted logs/configuration, verify effective access controls, assign an owner, and document teardown. Instructor assesses accuracy and reasoning.

