# MiMo Multi-Agent Content Pipeline

A production-style **multi-agent AI workflow** that turns a rough idea into a publishable content package: research brief, outline, draft, quality review, social snippets, and proof artifacts.

This repository was prepared for the **Xiaomi MiMo 100T Token Creator Incentive Plan** as proof of an agentic workflow used by an Indonesian creator/operator.

## Core problem solved

Creators who operate Telegram bots, crypto/airdrop automations, and AI infrastructure need to produce clear documentation fast. The manual workflow is slow:

1. collect context from chats, logs, browser pages, and terminal output;
2. decide what matters;
3. write a structured explanation;
4. review for accuracy and safety;
5. package proof for submissions, GitHub, or social media.

This project solves that by using **specialized AI agents** and deterministic scripts to transform raw operational evidence into an application-ready narrative.

## What it builds

Input:
- raw project idea;
- terminal logs;
- Telegram/chat context;
- screenshots or billing evidence;
- GitHub repo/live demo URL.

Output:
- `README.md` project story;
- `PROOF.md` usage + impact evidence;
- `docs/architecture.md` technical flow;
- `dashboard/status-report.md` reusable proof dashboard;
- generated content pack in `out/`.

## Agent roles

- **Orchestrator Agent** — breaks the goal into tasks, assigns specialists, merges outputs.
- **Research Agent** — extracts relevant facts from docs, site requirements, and prior logs.
- **Builder Agent** — creates files, scripts, repo structure, and proof templates.
- **Reviewer Agent** — checks clarity, factual consistency, sensitive data leaks, and application fit.
- **Evidence Agent** — converts logs/status into proof of usage and impact.

## Core logic flow

```text
User Goal
  ↓
Orchestrator decomposes task
  ↓
[Research Agent] → requirements + scoring criteria
[Builder Agent]  → repo files + scripts + templates
[Evidence Agent] → proof pack + metrics
  ↓
Reviewer Agent validates accuracy/safety
  ↓
Final package: GitHub repo + MiMo application text + proof artifacts
```

## Long-chain reasoning pattern

The workflow does not generate a single answer in one step. It uses staged reasoning:

1. **Intent detection** — understand whether the user wants code, documentation, upload, or form submission.
2. **Evidence collection** — inspect available files, logs, costs, agent sessions, and infrastructure status.
3. **Planning** — map required outputs to repository files.
4. **Generation** — create content and scripts.
5. **Review** — verify no private keys/secrets are included and claims are realistic.
6. **Packaging** — commit, push, and provide ready-to-paste application text.

## Impact

- Reduces application preparation from hours to minutes.
- Converts messy operational logs into structured proof.
- Improves approval odds by showing actual agent usage, not only a claim.
- Produces reusable documentation for future AI incentive programs.

## Quick start

```bash
git clone https://github.com/arrraaadeh-design/mimo-agent-project.git
cd mimo-agent-project
python3 scripts/generate_content_pack.py --idea "AI agent workflow for Xiaomi MiMo application"
bash scripts/health-check.sh
```

## Repository map

- `PROOF.md` — proof of usage and impact.
- `docs/architecture.md` — technical architecture.
- `docs/agent-workflow.md` — agent collaboration details.
- `docs/mimo-application-answer.md` — ready-to-paste form answers.
- `scripts/generate_content_pack.py` — creates a sample content pack.
- `scripts/health-check.sh` — verifies repo and environment.
- `config-examples/workflow.yaml` — example workflow config.
- `dashboard/status-report.md` — proof dashboard template.

## Status

This is a real repo package generated through an AI-agent workflow and intended to be linked in the MiMo 100T application form.
