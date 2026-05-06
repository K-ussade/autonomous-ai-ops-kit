# Task Queue Standard

## Purpose

This standard defines public-safe task queue documentation for supervised AI operations.

## Queue Fields

| Field | Description |
| --- | --- |
| Task ID | Stable identifier with no private data. |
| Status | Planned, Queued, In progress, Draft / review-required, Blocked, Approved, Published, Paused, Deprecated, or Private / Not public. |
| Owner | Human accountable owner or review role. |
| AI role card | Linked role card used for assistance. |
| Boundary | Public, Private, Sealed, or Mixed. |
| Inputs | Approved sources or placeholders. |
| Output | Expected artifact. |
| Review gate | Required reviewer and approval condition. |
| External action | Yes or No; if yes, human approval required. |
| Audit note | Decision summary and excluded sensitive material. |

## Lifecycle

1. Intake.
2. Boundary classification.
3. Role card selection.
4. Draft preparation.
5. Human review.
6. Approved external action or internal archive.
7. Audit note.

## Queue Rules

- Do not include credentials, tokens, secrets, private prompts, private model outputs, account screenshots, balances, or private records.
- Use placeholders for sensitive references.
- Mark synthetic tasks as synthetic.
- Mark private tasks as `Private / Not public` and keep the actual details outside this public repository.
- Do not treat queue status as proof of client outcome or production performance.
