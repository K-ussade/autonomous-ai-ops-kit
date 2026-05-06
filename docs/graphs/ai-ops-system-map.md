# AI Ops System Map

## Purpose

This graph shows the documentation components used to supervise AI-assisted operations without creating a live autonomous agent runtime.

## Mermaid Diagram

```mermaid
flowchart LR
  human["Human operator<br/>approval authority"]:::authority

  subgraph kit["Public documentation kit"]
    roles["Agent role cards"]:::public
    queue["Task queue standard"]:::public
    runbooks["Operator runbooks"]:::public
    gates["Review gates"]:::control
    audit["Audit fields"]:::control
    incidents["Incident response"]:::control
  end

  subgraph examples["Public-safe examples"]
    synthetic["Synthetic examples only"]:::synthetic
    templates["Reusable templates"]:::public
  end

  subgraph blocked["Blocked from public repo"]
    runtime["Live autonomous agent runtime"]:::sealed
    secrets["Secrets, credentials, tokens"]:::sealed
    privateData["Private data and sealed IP"]:::sealed
  end

  human --> gates
  roles --> queue
  queue --> runbooks
  runbooks --> gates
  gates --> audit
  gates --> incidents
  templates --> roles
  templates --> queue
  synthetic --> audit
  runtime -. not included .-> kit
  secrets -. blocked .-> kit
  privateData -. blocked .-> kit

  classDef authority fill:#eaf7ff,stroke:#027a9d,stroke-width:2px,color:#083344;
  classDef public fill:#edf7ed,stroke:#3a7d3a,color:#1f3d1f;
  classDef control fill:#fff7ed,stroke:#c2410c,color:#431407;
  classDef synthetic fill:#f4edff,stroke:#6941c6,color:#2f1b63;
  classDef sealed fill:#fdecec,stroke:#b42318,stroke-width:2px,color:#5f1711;
```

## Interpretation Notes

- The kit documents operating controls and does not execute work.
- Human approval controls external action, publication, and sensitive handling.
- Templates and examples support repeatable documentation without exposing real operations.

## Boundary Notes

- Live autonomous agents, credentials, private data, private prompts, model outputs, and sealed YOSO-YAi LLC IP are blocked from the public repository.
- Synthetic examples are acceptable only when clearly labeled.

## Follow-Up Actions

- Add new role cards only when their review gates and refusal triggers are documented.
- Update the validation script when new required sections are added.
