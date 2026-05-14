# Architecture

## High-level architecture

```text
Telegram / CLI Request
        ↓
Orchestrator Agent
        ↓
Task Planner ──→ Todo State
        ↓
Specialist Agents / Tools
  ├─ Research: read program requirements
  ├─ Builder: create repo files and scripts
  ├─ Evidence: collect logs and status
  └─ Reviewer: validate final answers
        ↓
GitHub Repository + Application Text + Proof Pack
```

## Data flow

1. User submits a project goal.
2. Orchestrator identifies required deliverables.
3. Builder creates repo structure.
4. Evidence module generates logs and proof template.
5. Reviewer checks for missing criteria:
   - core problem;
   - core logic flow;
   - agent collaboration;
   - proof of usage;
   - impact.
6. Git uploads final repo.

## Why multi-agent?

A single prompt often mixes planning, writing, code, and review. This pipeline separates concerns:

- planning quality improves because the orchestrator does not write everything directly;
- evidence quality improves because proof is treated as a first-class artifact;
- safety improves because review checks for secret leakage;
- outputs become repeatable through scripts and templates.
