# AI Ops Standard

## Purpose

This standard defines how AI-assisted operations are documented when tasks may resemble autonomous workflows but remain under human authority.

## Core Rules

| Rule | Requirement |
| --- | --- |
| Human authority | A human operator approves scope, external action, publication, escalation, and sensitive handling. |
| Role definition | Every AI-assisted task references an agent role card before work starts. |
| Task traceability | Every task has a brief, queue state, owner, risk label, review gate, and completion note. |
| Public boundary | Public examples are synthetic and cannot expose private operations or sealed IP. |
| External action | No external action occurs until the review gate is marked approved by a human. |
| Incident readiness | Unexpected behavior, boundary drift, or unsafe output is logged through the incident process. |

## Minimum Operating Artifacts

| Artifact | Required Fields |
| --- | --- |
| Agent role card | Role, allowed inputs, forbidden inputs, allowed outputs, human review gates, refusal triggers. |
| Task brief | Purpose, source material, public/private classification, expected output, deadline, reviewer. |
| Task queue entry | Status, priority, owner, role card, risk label, next review gate. |
| Review gate | Scope check, boundary check, claim check, publication check, approval decision. |
| Audit note | Task id, reviewer, decision, artifact links, excluded sensitive material. |
| Incident log | Trigger, severity, containment, escalation owner, resolution, follow-up. |

## Operating Levels

| Level | Description | Required Control |
| --- | --- | --- |
| Manual assist | AI drafts or summarizes for a human. | Human review before use. |
| Guided workflow | AI follows a defined checklist and prepares artifacts. | Human approval before state changes. |
| Supervised batch | AI processes a public-safe batch under a documented task brief. | Sampling, audit notes, and publication gate. |
| Prohibited autonomy | AI acts externally without approval. | Not allowed in this repository. |

## Refusal Triggers

Stop and escalate when a task asks for secrets, credentials, private prompts, private model outputs, donor data, student data, volunteer private data, customer data, sealed YOSO-YAi LLC IP, exact sensitive infrastructure locations, security-sensitive NEURONA details, or unsupported outcome claims.
