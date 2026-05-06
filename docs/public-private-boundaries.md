# Public / Private / Sealed Boundaries

## Purpose

This document defines what may and may not appear in `autonomous-ai-ops-kit`.

## Boundary Classes

| Boundary | Meaning | Handling |
| --- | --- | --- |
| Public | Safe to publish without exposing sensitive material. | May appear in this repository. |
| Private | Authorized operating group only. | Do not include details here. Use placeholders or status labels. |
| Sealed | Explicit human authorization required before excerpt, release, or summary. | Block from this repository. |
| Mixed | Contains both public and non-public material. | Split public-safe summary from non-public details. |

## Allowed Public Material

- public-safe standards;
- synthetic examples;
- templates with placeholders;
- Mermaid diagrams showing process and authority;
- public links to existing repositories;
- status-labeled public documentation.

## Forbidden Public Material

- live autonomous agents or runnable orchestration;
- private prompts, private model outputs, private evaluations, private training corpora, or raw logs;
- credentials, tokens, API keys, secrets, account screenshots, balances, or access instructions;
- donor data, student data, school private data, volunteer private data, customer data, or private Foundation operations;
- exact sensitive infrastructure locations or security-sensitive NEURONA operational details;
- sealed YOSO-YAi LLC IP;
- unsupported active service, client outcome, performance, release, or production operation claims.

## Review Rule

When unsure, classify the material as private or sealed and exclude it from the public repository until a human reviewer explicitly approves a public-safe version.
