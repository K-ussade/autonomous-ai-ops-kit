# Review Gates

## Purpose

Review gates prevent AI-assisted work from crossing public, external, legal, security, financial, or governance boundaries without human approval.

## Gate Table

| Gate | Trigger | Minimum Decision |
| --- | --- | --- |
| Scope gate | New task or changed request. | Task is allowed, refused, or escalated. |
| Source gate | Source material is added. | Source is public-safe, private, sealed, or excluded. |
| Claim gate | Output makes factual, capability, release, or service claims. | Claim is supported, status-labeled, or removed. |
| Boundary gate | Output references entity, Foundation, customer, donor, student, volunteer, or infrastructure material. | Boundary is preserved or work is stopped. |
| External action gate | Output would be published, pushed, posted, sent, released, or linked as proof. | Human approval required before action. |
| Incident gate | Unsafe output, data exposure, or authority drift is found. | Containment and escalation complete before work resumes. |

## Approval Record

Each approval record should include:

- reviewer;
- artifact;
- decision;
- date;
- status label;
- boundary classification;
- excluded material;
- follow-up action.

## Non-Approval

Silence, generated confidence, successful validation, or lack of visible errors is not approval. Human approval is a recorded decision.
