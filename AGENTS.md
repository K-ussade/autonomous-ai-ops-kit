# AGENTS.md

This file governs Codex work inside `autonomous-ai-ops-kit`.

## Repository Role

`autonomous-ai-ops-kit` is a public-safe AI operations documentation kit. It defines supervised workflow standards, role cards, task queues, review gates, incident logs, escalation notes, audit fields, runbooks, and synthetic examples.

It is not an autonomous agent runtime, trading bot, production operations system, private prompt library, account automation layer, or live execution queue.

## Authority

- Alexandra Caussade stewards this repository through the K-ussade public technical brand/account surface.
- Human review remains upstream of external action, publication, escalation, and sensitive-claim decisions.
- Codex may draft public-safe documentation, templates, synthetic examples, diagrams, and validation checks.
- Codex is not operations authority, legal authority, security authority, financial authority, or publication authority.

## Entity Boundary Rules

- YOSO-YAi LLC and the 218 Network Foundation are distinct.
- The Foundation is not a YOSO-YAi LLC product, marketing arm, or CSR project.
- YOSOR is a product of YOSO-YAi LLC, not a separate legal entity.
- Do not use Foundation work as company marketing proof.
- Do not use company product language to define Foundation legitimacy.

## Public Boundary

Allowed:

- public-safe operating standards;
- synthetic examples;
- role-card and runbook templates;
- review-gate and task-queue templates;
- public-safe Mermaid diagrams;
- status-labeled links to public repositories.

Forbidden:

- live autonomous agents;
- runnable agent orchestration;
- unattended external actions;
- private prompts or private model outputs;
- donor data;
- student data;
- school private data;
- volunteer private data;
- private Foundation operations;
- customer data;
- account screenshots, balances, API keys, credentials, tokens, or secrets;
- private training corpora;
- security-sensitive infrastructure details;
- security-sensitive NEURONA operational details;
- sealed YOSO-YAi LLC IP;
- unsupported client outcomes, active service claims, or performance claims.

## Writing Rules

- Write in precise infrastructure-tech language.
- Mark examples as synthetic.
- Use concrete review gates and status labels.
- Keep every public/private/sealed boundary explicit.
- Do not create code that operates accounts, executes external actions, schedules live agents, or bypasses human review.
- Do not imply this repository proves live agent operation or client outcomes.

## Validation

Before final response after edits:

1. Run `scripts/validate-ai-ops-kit.sh`.
2. Check `git status --short`.
3. State validation result and residual human review needs.
