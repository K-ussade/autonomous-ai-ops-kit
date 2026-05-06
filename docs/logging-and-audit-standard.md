# Logging And Audit Standard

## Purpose

This standard defines public-safe audit fields for supervised AI operations. It does not authorize storage of private logs in this repository.

## Audit Record Fields

| Field | Description |
| --- | --- |
| Task ID | Non-sensitive identifier. |
| Artifact | Document, template, graph, or public-safe output under review. |
| AI assistance | Role card or workflow used. |
| Source class | Public, Private, Sealed, Mixed, or Synthetic. |
| Reviewer | Human reviewer or review role. |
| Decision | Approved, returned, blocked, escalated, or archived. |
| External action | Whether publication, push, post, release, or outreach was requested. |
| Boundary exclusions | Sensitive materials explicitly excluded. |
| Follow-up | Required correction, validation, or review. |

## Logging Rules

- Do not log secrets, credentials, tokens, private prompts, private model outputs, account screenshots, balances, raw private records, or sensitive infrastructure details.
- Use summaries and placeholders for private context.
- Keep public audit examples synthetic.
- Mark real private audit records as `Private / Not public` and store them outside this public repository.

## Audit Review

An audit record supports traceability. It is not approval by itself. Approval requires a recorded human decision.
