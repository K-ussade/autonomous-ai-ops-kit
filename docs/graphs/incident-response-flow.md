# Incident Response Flow

## Purpose

This graph shows how AI operations incidents are contained, escalated, reviewed, and used to improve documentation controls.

## Mermaid Diagram

```mermaid
flowchart TD
  detect["Detect issue"]:::control
  contain["Contain affected artifact"]:::control
  classify["Classify severity"]:::control
  escalate["Human escalation"]:::authority
  correct["Correct or remove material"]:::draft
  privatePath["Private security path"]:::sealed
  publicNote["Public-safe incident note"]:::public
  update["Update standard or validator"]:::public

  detect --> contain
  contain --> classify
  classify -->|low or medium| escalate
  classify -->|high or critical| privatePath
  privatePath --> escalate
  escalate --> correct
  correct --> publicNote
  correct --> update

  classDef authority fill:#eaf7ff,stroke:#027a9d,stroke-width:2px,color:#083344;
  classDef public fill:#edf7ed,stroke:#3a7d3a,color:#1f3d1f;
  classDef control fill:#fff7ed,stroke:#c2410c,color:#431407;
  classDef draft fill:#f4edff,stroke:#6941c6,color:#2f1b63;
  classDef sealed fill:#fdecec,stroke:#b42318,stroke-width:2px,color:#5f1711;
```

## Interpretation Notes

- Containment happens before public explanation.
- High and critical issues move through a private path.
- Public notes must be sanitized and should focus on process correction.

## Boundary Notes

- Secrets, credentials, private data, security-sensitive details, and sealed IP are never described in public incident notes.
- Incident response does not authorize publishing the affected material.

## Follow-Up Actions

- Add validator checks when an incident reveals a repeated documentation risk.
- Keep severity definitions synchronized with `docs/incident-response.md`.
