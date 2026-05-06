# Agent Role Cards

## Purpose

Agent role cards define what an AI assistant may do for a specific supervised workflow.

## Required Fields

| Field | Requirement |
| --- | --- |
| Role name | Clear functional label. |
| Purpose | The narrow job the assistant may perform. |
| Allowed inputs | Public-safe sources the role may use. |
| Forbidden inputs | Sensitive material the role must refuse. |
| Allowed outputs | Draft artifacts the role may produce. |
| Review gates | Human checks required before reuse or external action. |
| Escalation triggers | Conditions requiring stop-and-review. |
| Status | Planned, Scaffolded, Synthetic, Draft / review-required, Published, Paused, Deprecated, or Private / Not public. |

## Public-Safe Role Types

| Role | Permitted Use | Required Human Review |
| --- | --- | --- |
| Documentation drafter | Draft public-safe documentation from approved sources. | Before publication. |
| Source organizer | Create citation or source inventory from public sources. | Before claims are reused. |
| Queue assistant | Prepare task summaries and status updates. | Before assignment or external reporting. |
| Incident scribe | Draft incident notes from human-approved facts. | Before sharing or closure. |

## Forbidden Role Types

- credentialed account operator;
- live autonomous publisher;
- financial trading bot;
- secret scanner that prints secrets into public logs;
- private prompt extractor;
- sealed IP summarizer;
- external outreach sender without human approval.
