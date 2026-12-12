# Estimated AWS cost and budget preservation

Region: us-east-1, Linux t3.micro, encrypted 8 GiB gp3 root volume, one in-use public IPv4 address. Rates checked December 9, 2026; estimates, not observed billing.

| Resource | Assumed rate | 90 minutes | 180 minutes |
|---|---:|---:|---:|
| EC2 t3.micro | $0.0104/hour | $0.01560 | $0.03120 |
| Public IPv4 | $0.005/hour | $0.00750 | $0.01500 |
| EBS gp3 capacity | $0.08/GiB-month × 8 / 730 hours | $0.00132 | $0.00263 |
| **Modeled total** | | **$0.02442** | **$0.04883** |

20 separate three-hour sessions under the same assumptions: approximately $0.98. Actual billing uses applicable metering and duration; 730 hours is a simplifying monthly estimate. Excludes additional traffic, T3 surplus CPU credits, extra storage or snapshots, CTFd hosting, taxes and instructor time. No NAT Gateway, load balancer or paid managed database in this template. Dedicated VPC, subnet, security group, route table and internet gateway have no modeled hourly charge by themselves.

Budget controls: use the smallest suitable instance; constrain SSH source, avoid unnecessary resources; terminate EC2 after selected runtime; delete the entire stack after use; verify EBS and IPv4 release, and check for failed deletion or leftover resources. Record actual Learner Lab budget before/after and allow for delayed billing updates. Do not claim cost measured until recorded.

Sources: [AWS T3 prices](https://aws.amazon.com/ec2/instance-types/t3/), [AWS VPC pricing](https://aws.amazon.com/vpc/pricing/), [AWS EBS gp3](https://aws.amazon.com/ebs/general-purpose/).

## Budget preservation and evidence for the final

The baseline covers the Linux host, disk and public address. Coach, session reviews and the drill run on that host. They add no separate service to the model. CPU use and bootstrap time are part of the live measurement. The optional module adds a detached security group and empty private S3 bucket; any S3 requests and other billable usage are outside the modeled total. No new paid services are required for the capstone.

- Before starting the session, record remaining Learner Lab budget and usage shown in AWS Details or the lab toolbar.
- Set an appropriate runtime (90 minutes by default, within the session budget). Confirm only intended resources were provisioned.
- At completion, delete the entire CloudFormation stack, not merely the EC2 instance. Verify the instance, attached storage, public IPv4 and other stack resources are removed. If enabled, verify the empty training bucket and detached security group too.
- Record remaining budget/usage again and note that billing can lag. A displayed $0 does not establish zero actual cost. Do not substitute the model for billing evidence.
- For independent AWS accounts, use billing alerts and approved budgets; alerts do not guarantee a hard cap.

| Evidence field | Actual observation |
| --- | --- |
| Starting Learner Lab budget / usage | Pending capture |
| Stack create start and completion time | Pending capture |
| Configured runtime and actual duration | Pending capture |
| Stack deletion status and verification | Pending capture |
| Ending usage and observation time | Pending capture |
| Measured incremental spend | Pending billing availability |

The estimate above is sufficient to explain the unit-cost model; completing the observation table strengthens validation without requiring new infrastructure.
