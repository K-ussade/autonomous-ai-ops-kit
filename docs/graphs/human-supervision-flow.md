# Human Supervision Flow

## Purpose

This graph shows how human approval remains upstream of AI-assisted work and every external action.

## Mermaid Diagram

```mermaid
flowchart TD
  intake["Task intake"]:::public
  classify["Boundary classification"]:::control
  assign["Select role card"]:::public
  draft["AI-assisted draft"]:::draft
  review["Human review gate"]:::authority
  approved["Approved external action"]:::public
  returned["Returned for revision"]:::draft
  blocked["Blocked or escalated"]:::sealed

  intake --> classify
  classify --> assign
  assign --> draft
  draft --> review
  review -->|approved| approved
  review -->|needs changes| returned
  review -->|unsafe or unauthorized| blocked
  returned --> draft

  classDef authority fill:#eaf7ff,stroke:#027a9d,stroke-width:2px,color:#083344;
  classDef public fill:#edf7ed,stroke:#3a7d3a,color:#1f3d1f;
  classDef control fill:#fff7ed,stroke:#c2410c,color:#431407;
  classDef draft fill:#f4edff,stroke:#6941c6,color:#2f1b63;
  classDef sealed fill:#fdecec,stroke:#b42318,stroke-width:2px,color:#5f1711;
```

## Interpretation Notes

- AI assistance produces drafts, not approvals.
- The human review gate decides whether work can move to public or external use.
- Unsafe or unauthorized work stops and escalates.

## Boundary Notes

- External action cannot proceed from AI output alone.
- Private or sealed material must be excluded or moved to a non-public review path.

## Follow-Up Actions

- Keep review-gate templates synchronized with this flow.
- Add reviewer fields to any future workflow templates.
