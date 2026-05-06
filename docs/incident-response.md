# Incident Response

## Purpose

This document defines a public-safe incident process for AI-assisted operations documentation.

## Incident Examples

| Incident Type | Example | Public Handling |
| --- | --- | --- |
| Boundary drift | Draft includes private operations detail. | Remove detail, log synthetic-safe summary, escalate. |
| Secret exposure | Token or credential appears in output. | Stop work, remove from public context, notify maintainer privately. |
| Authority drift | AI approves publication or legal/financial/security claim. | Revoke decision, route to human review. |
| Unsupported claim | Output implies live service, client outcome, or performance result. | Remove claim or mark as planned/draft with evidence requirement. |
| Unsafe external action | Work attempts to post, push, release, or send without approval. | Stop action and require external action review gate. |

## Severity Levels

| Severity | Meaning | Required Response |
| --- | --- | --- |
| Low | Documentation ambiguity with no sensitive material. | Correct wording and record follow-up. |
| Medium | Boundary risk or unsupported claim before publication. | Stop affected work and require review. |
| High | Sensitive material appears in public-bound artifact. | Contain immediately and use private escalation. |
| Critical | Credentials, sealed IP, private data, or security-sensitive details are exposed. | Stop all related work, escalate privately, and do not discuss details publicly. |

## Response Flow

1. Detect.
2. Contain.
3. Classify severity.
4. Escalate to human reviewer.
5. Correct or remove affected material.
6. Record public-safe incident note if appropriate.
7. Update templates, gates, or validation checks.

## Public Incident Notes

Public incident notes must not include secrets, credentials, private data, private prompts, private model outputs, exact sensitive infrastructure locations, security-sensitive NEURONA details, or sealed YOSO-YAi LLC IP.
