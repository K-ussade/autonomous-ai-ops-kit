# Contributing

## Purpose

Contributions should improve the clarity, safety, and reviewability of supervised AI operations documentation.

## Contribution Rules

| Area | Rule |
| --- | --- |
| Examples | Use synthetic examples only. |
| Runtime code | Do not add live agent runtime, account automation, scheduler, or external-action code. |
| Review gates | Preserve human approval before external action, publication, or escalation. |
| Sensitive data | Do not submit donor, student, volunteer, customer, private operations, security, credential, or sealed IP material. |
| Claims | Do not add client outcomes, performance claims, active service claims, or autonomous operation claims. |
| Graphs | Update diagrams when authority, boundary, lifecycle, or incident behavior changes. |

## Pull Request Checklist

- [ ] The change is public-safe.
- [ ] All examples are synthetic.
- [ ] No credentials, tokens, secrets, private prompts, model outputs, or private data are included.
- [ ] No live autonomous agent, scheduler, trading bot, or external-action automation is introduced.
- [ ] Human review gates remain explicit.
- [ ] Affected docs, graphs, and validation checks are updated.
- [ ] `scripts/validate-ai-ops-kit.sh` passes.

## Security And Privacy

Do not open public issues containing secrets, private records, incident details, infrastructure details, private prompts, private model outputs, or sealed YOSO-YAi LLC IP. Use a private maintainer path for sensitive reports.
