# Task Lifecycle Flow

## Purpose

This graph shows how a supervised AI operations task moves from intake to audit closure.

## Mermaid Diagram

```mermaid
flowchart LR
  intake["Intake"]:::public
  triage["Triage<br/>purpose and boundary"]:::control
  queue["Queued"]:::public
  work["Draft work"]:::draft
  review["Review gate"]:::authority
  publish["Published or external action"]:::public
  archive["Internal archive"]:::private
  audit["Audit note"]:::control
  incident["Incident path"]:::sealed

  intake --> triage
  triage --> queue
  queue --> work
  work --> review
  review -->|approved public| publish
  review -->|private only| archive
  review -->|unsafe| incident
  publish --> audit
  archive --> audit
  incident --> audit

  classDef authority fill:#eaf7ff,stroke:#027a9d,stroke-width:2px,color:#083344;
  classDef public fill:#edf7ed,stroke:#3a7d3a,color:#1f3d1f;
  classDef control fill:#fff7ed,stroke:#c2410c,color:#431407;
  classDef draft fill:#f4edff,stroke:#6941c6,color:#2f1b63;
  classDef private fill:#f0f2f5,stroke:#5d6673,color:#20242a;
  classDef sealed fill:#fdecec,stroke:#b42318,stroke-width:2px,color:#5f1711;
```

## Interpretation Notes

- Boundary classification occurs before the task is queued.
- Human review decides whether work becomes public, stays private, or enters incident handling.
- Audit notes record decisions without exposing private material.

## Boundary Notes

- Private archive content is not stored in this public repository.
- Public audit notes use summaries and placeholders.

## Follow-Up Actions

- Add task-type-specific queue examples only when they are synthetic.
- Review lifecycle statuses before using them in external portfolio claims.
