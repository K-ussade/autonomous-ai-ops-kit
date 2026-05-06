# Architecture

## Purpose

This document defines the documentation architecture for `autonomous-ai-ops-kit`.

The repository is an operations documentation kit. It is not an autonomous agent runtime, not an execution system, not a scheduler, and not a credentialed automation layer.

## Architecture Overview

| Layer | Files | Role |
| --- | --- | --- |
| Public entry | `README.md`, `AGENTS.md`, `CONTRIBUTING.md`, `SECURITY.md` | State repository purpose, authority, contribution boundaries, and security scope. |
| Operating standards | `docs/*.md` | Define supervised AI operations rules, human review, task queues, audit fields, status language, and incident response. |
| Graphs | `docs/graphs/*.md` | Explain authority, lifecycle, incident, and public/private boundaries. |
| Templates | `templates/*.template.md` | Provide reusable public-safe forms for operations documentation. |
| Examples | `examples/*.md` | Demonstrate use with synthetic data only. |
| Validation | `scripts/validate-ai-ops-kit.sh` | Checks required files, graph sections, boundary language, and synthetic-example labeling. |

## Operating Model

```text
task intake -> scope classification -> role assignment -> draft work -> human review -> approved external action or internal archive
```

Every external action requires a human review gate. External actions include publication, account updates, outreach, repository pushes, issue comments that make commitments, release notes, and any action that changes a public or operational surface.

## Documentation Boundaries

| Boundary | Rule |
| --- | --- |
| Public | Standards, templates, synthetic examples, diagrams, and status-labeled public links. |
| Private | Real task queues, private prompts, private model outputs, operational logs, internal incidents, and review notes. |
| Sealed | Restricted IP, sealed workflows, protected methods, private training corpora, credentials, and sensitive infrastructure details. |

## Non-Runtime Rules

- Do not add live autonomous agents.
- Do not add runnable agent orchestration.
- Do not add account automation or external-action code.
- Do not add credentials, tokens, API keys, account screenshots, balances, private prompts, or private model outputs.
- Do not imply this repository operates production workflows.

## Quality Gate

The repository is complete only when validation passes, diagrams include required operational notes, examples are synthetic, and human review gates remain explicit before any external action.
