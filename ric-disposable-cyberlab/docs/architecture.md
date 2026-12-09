# Cloudx-CTF architecture

## As built — verified December 8, 2026 (US Eastern)
```mermaid
flowchart LR
    I[Instructor workstation] -->|Learner Lab console| CF[AWS CloudFormation]
    I -->|SSH TCP 22, source /32| VM
    subgraph AWS[AWS Academy Learner Lab / us-east-1]
        CF -->|provisions| VPC
        subgraph VPC[Dedicated VPC 10.72.0.0/16]
            IGW[Internet gateway and route table]
            subgraph Subnet[Public subnet 10.72.1.0/24 / us-east-1a]
                VM[EC2 t3.micro / Amazon Linux 2023]
                VM --> GR[Python grader and local JSON report]
                VM --> EBS[Encrypted 8 GiB gp3 root volume]
                VM --> TIMER[Instance termination timer]
            end
            IGW --- VM
        end
    end
    I -. manually reviews .-> GR
    CTFD[Self-hosted CTFd / Proxmox] -. guided challenges and hints .-> I
```

Verified: CloudFormation CREATE_COMPLETE, SSH from Windows, a 20/100 baseline, file mode 0644 → 0600 and 100/100 with reflection, JSON report, EC2 later observed Terminated. This is evidence from an instructor-operated lab, not a business pilot. Complete stack deletion still needs documented verification. Termination is consistent with the timer; exact cause/timing has not been independently checked.

Security: dedicated VPC, public IPv4 restricted SSH, existing instructor key, IMDSv2 required, encrypted root volume; no separate IAM identity for students. Do not expose instructor SSH, privileged grading, or real secrets to untrusted learners. One instance is not multi-tenant isolation. The deployment operator reports the guided CTFd catalog and onboarding are live on Proxmox and persist after restart. The portal provides manual completion codes; it does not invoke AWS graders or launch labs. The separate local instructor console is not required for the hosted portal.

## Target architecture (not implemented)
CTFd provides challenge catalog, teams, hints, persistent progress. An authenticated launch/status API would create isolated per-student environments using least privilege and temporary credentials, track expiration, validate attempt-specific results and submit trusted completion records. A teardown worker would remove entire stacks; a separate persistent store would retain authorized reports. API Gateway, Lambda, EventBridge, Terraform and centralized telemetry are future options, not deployed services.

## Design trade-off
Manual CloudFormation deployment avoids dependencies on restricted classroom IAM operations and proves IaC reproducibility. It sacrifices one-click self-service and complete automated teardown. Start with instructor-controlled pilot use; only offer self-service after secure identity binding, tenant isolation and lifecycle cleanup have been tested.

## Optional v0.2 extension (not live-tested)

With `EnableAwsSecurityChallenge=true`, CloudFormation adds a detached training security group in the VPC and an empty private S3 bucket. The actual EC2 instance continues to use its restricted instructor group. An independent, read-only AWS CLI grader checks specific resource state. See [AWS module guide](../learner-lab-demo/AWS-SECURITY-MODULE.md). No public bucket or attached overbroad group is created.
