# Public Private Boundary Map

## Purpose

This graph shows what belongs in the public AI operations kit and what must remain private or sealed.

## Mermaid Diagram

```mermaid
flowchart LR
  subgraph public["Public repository"]
    standards["Standards"]:::public
    templates["Templates"]:::public
    diagrams["Mermaid diagrams"]:::public
    examples["Synthetic examples"]:::synthetic
  end

  subgraph private["Private operating context"]
    realQueues["Real task queues"]:::private
    reviewNotes["Private review notes"]:::private
    modelOutputs["Private prompts and model outputs"]:::private
  end

  subgraph sealed["Sealed or blocked"]
    secrets["Credentials, tokens, API keys"]:::sealed
    sealedIP["Sealed YOSO-YAi LLC IP"]:::sealed
    sensitiveOps["Security-sensitive operations"]:::sealed
  end

  standards --> templates
  templates --> examples
  realQueues -. summarized only .-> standards
  reviewNotes -. public-safe status only .-> standards
  modelOutputs -. excluded .-> public
  secrets -. blocked .-> public
  sealedIP -. blocked .-> public
  sensitiveOps -. blocked .-> public

  classDef public fill:#edf7ed,stroke:#3a7d3a,color:#1f3d1f;
  classDef synthetic fill:#f4edff,stroke:#6941c6,color:#2f1b63;
  classDef private fill:#f0f2f5,stroke:#5d6673,color:#20242a;
  classDef sealed fill:#fdecec,stroke:#b42318,stroke-width:2px,color:#5f1711;
```

## Interpretation Notes

- The public repo contains reusable documentation structure, not private operating records.
- Private task queues and review notes may influence standards only through public-safe summaries.
- Sealed and security-sensitive material is blocked.

## Boundary Notes

- Donor data, student data, volunteer private data, customer data, private Foundation operations, exact sensitive infrastructure locations, private training corpora, secrets, tokens, and sealed YOSO-YAi LLC IP are excluded.
- Public examples must remain synthetic.

## Follow-Up Actions

- Review new examples against this map before publication.
- Update boundary language if future public-safe repo categories are added.
