# Challenge 02 — AWS lab security review

**Status:** Authored exercise, not yet tested in a live learner session. Read-only and instructor reviewed. Use only your assigned Cloudx-CTF stack in AWS Academy Learner Lab.

## Mission
Verify the deployed infrastructure rather than relying on the template alone.

| Control | Where to inspect | Expected configuration (verify actual state) |
|---|---|---|
| SSH source | EC2 → instance → Security → security group ingress | TCP 22, instructor's current IPv4 /32 |
| Instance metadata | EC2 instance details / metadata options | IMDSv2 required |
| Root volume | EC2 Storage → attached EBS volume | Encrypted gp3, 8 GiB, delete on termination |
| Network boundary | VPC/subnet/route table in assigned stack | Dedicated VPC and public subnet, internet gateway |
| Expiration | Instructor checks cloudx-expire.timer; EC2 state after expiry | EC2 termination; stack networking requires manual deletion |

## Instructor checklist (100 points)
- 25: report actual inbound SSH rule and why unrestricted SSH is unsafe.
- 20: verify metadata token requirement.
- 20: verify encrypted root volume and deletion policy.
- 20: explain public subnet trade-off and network isolation limits.
- 15: explain termination vs. whole-stack teardown and cost preservation.

Do not modify controls, use privileged credentials outside the assigned account, or create additional resources. Use screenshots or notes with sensitive identifiers removed. Instructor reviews the evidence; this is not an automated score and the current CTFd pilot requires manual completion approval.

## Next phase
A purpose-built AWS-native misconfiguration lab with scoped, separate student credentials can be designed after this review is validated. ScoutSuite or other AWS audit tooling may be useful in a separately authorized, isolated account; it is not necessary to run an account-wide scan in the shared classroom environment.
