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
