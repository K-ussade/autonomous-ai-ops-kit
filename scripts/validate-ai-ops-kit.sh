#!/usr/bin/env bash
set -u

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

required_files=(
  "README.md"
  "AGENTS.md"
  "CONTRIBUTING.md"
  "SECURITY.md"
  "CHANGELOG.md"
  "docs/architecture.md"
  "docs/ai-ops-standard.md"
  "docs/human-in-the-loop-standard.md"
  "docs/agent-role-cards.md"
  "docs/task-queue-standard.md"
  "docs/review-gates.md"
  "docs/incident-response.md"
  "docs/public-private-boundaries.md"
  "docs/logging-and-audit-standard.md"
  "docs/status-language.md"
  "docs/graphs/ai-ops-system-map.md"
  "docs/graphs/human-supervision-flow.md"
  "docs/graphs/task-lifecycle-flow.md"
  "docs/graphs/incident-response-flow.md"
  "docs/graphs/public-private-boundary-map.md"
  "templates/agent-role-card.template.md"
  "templates/task-brief.template.md"
  "templates/review-gate.template.md"
  "templates/operator-runbook.template.md"
  "templates/incident-log.template.md"
  "templates/escalation-note.template.md"
  "templates/weekly-ops-report.template.md"
  "examples/README.md"
  "examples/synthetic-agent-role-card-example.md"
  "examples/synthetic-weekly-ops-report-example.md"
  "scripts/validate-ai-ops-kit.sh"
)

required_graph_sections=(
  "## Purpose"
  "## Mermaid Diagram"
  "## Interpretation Notes"
  "## Boundary Notes"
  "## Follow-Up Actions"
)

missing=0

printf "Autonomous AI Ops Kit Validation\n"
printf "Root: %s\n\n" "$ROOT_DIR"

for file in "${required_files[@]}"; do
  if [ -f "$ROOT_DIR/$file" ]; then
    printf "PASS  %s\n" "$file"
  else
    printf "FAIL  %s\n" "$file"
    missing=$((missing + 1))
  fi
done

printf "\nGraph Structure Checks\n"

for graph in "$ROOT_DIR"/docs/graphs/*.md; do
  [ -f "$graph" ] || continue
  rel="${graph#$ROOT_DIR/}"
  for section in "${required_graph_sections[@]}"; do
    if grep -qF "$section" "$graph"; then
      printf "PASS  %s contains %s\n" "$rel" "$section"
    else
      printf "FAIL  %s missing %s\n" "$rel" "$section"
      missing=$((missing + 1))
    fi
  done
done

printf "\nBoundary Language Checks\n"

for term in "not an autonomous agent runtime" "human approval" "external action" "Synthetic" "Draft / review-required" "Private / Not public" "donor data" "student data" "volunteer private data" "customer data" "private Foundation operations" "private training corpora" "credentials" "tokens" "API keys" "secrets" "security-sensitive NEURONA operational details" "sealed YOSO-YAi LLC IP"; do
  if grep -Riq "$term" "$ROOT_DIR"/README.md "$ROOT_DIR"/AGENTS.md "$ROOT_DIR"/docs "$ROOT_DIR"/templates "$ROOT_DIR"/examples; then
    printf "PASS  required term present: %s\n" "$term"
  else
    printf "FAIL  required term missing: %s\n" "$term"
    missing=$((missing + 1))
  fi
done

printf "\nSynthetic Example Checks\n"

for example in "$ROOT_DIR"/examples/synthetic-*.md; do
  rel="${example#$ROOT_DIR/}"
  if grep -qF "Synthetic" "$example" && grep -Eiq "no real|not describe real|No live" "$example"; then
    printf "PASS  %s is clearly synthetic\n" "$rel"
  else
    printf "FAIL  %s lacks synthetic non-claim language\n" "$rel"
    missing=$((missing + 1))
  fi
done

printf "\nRuntime Exclusion Checks\n"

if grep -Riq "Do not add live autonomous agents" "$ROOT_DIR"/AGENTS.md "$ROOT_DIR"/docs && \
   grep -Riq "documentation-only" "$ROOT_DIR"/README.md "$ROOT_DIR"/SECURITY.md; then
  printf "PASS  live autonomous runtime is excluded\n"
else
  printf "FAIL  runtime exclusion language missing\n"
  missing=$((missing + 1))
fi

if [ "$missing" -eq 0 ]; then
  printf "\nResult: PASS - autonomous AI ops kit repository is complete.\n"
  exit 0
fi

printf "\nResult: FAIL - %s required check(s) failed.\n" "$missing"
exit 1
