# Cloudx-CTF — source code

[Project home](../README.md) · [Live portal](https://ctf.hmax.space) · [Illustrated Getting Started](learner-lab-demo/GETTING-STARTED.md) · [Documentation index](docs/README.md)

This directory contains the working instructor-operated AWS demo, hosted CTFd pilot configuration and experimental platform code.

| Directory | Purpose / status |
| --- | --- |
| [learner-lab-demo/](learner-lab-demo/) | CloudFormation template, verified Linux grader, optional AWS grader, tests and annotated deployment screenshots |
| [ctf/](ctf/) | Challenge materials |
| [frontend/](frontend/) | CTFd challenge manifest, installer and optional private instructor console; hosted portal setup documented here |
| [docs/](docs/) | Architecture, evidence, costs, requirements, mentorship and roadmap |
| [backend/](backend/) | Experimental launch/status/destroy scaffolding; not part of the verified deployment |
| [infrastructure/](infrastructure/) | Experimental Terraform scaffolding; CloudFormation is the supported demo deployment path |
| [scripts/](scripts/) | Development helper scripts; review before use |

See [Architecture](docs/architecture.md) for the single canonical diagram and the distinction between current and planned features.
