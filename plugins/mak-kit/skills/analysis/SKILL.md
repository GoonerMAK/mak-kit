---
name: analysis
description: Competitive analysis of technical options backed by internet evidence — pick the stack, framework, library, database or architecture that matches current industry practice for this exact problem. Runs the `analyst` subagent (Sonnet, high effort) so the main context stays small. Use when the user says "analysis", "which stack", "best practice for X", "compare A vs B", or when the intake skill hits a stack/library decision that needs evidence.
---

# Analysis

## 1. Frame the decision (main model, no tools)
Write a brief for the subagent, ≤120 words:
- Problem in one sentence, and the specific decision (e.g. "real-time updates: WebSocket vs SSE vs polling").
- Constraints: time limit, who runs it (reviewer's machine? deploy?), the user's strongest stack (React + Vite, Express, Postgres, Prisma, TypeScript), team size.
- 2–4 candidate options, always including the user's default stack, so the evidence must beat it.
- If a `/community-research` table exists for this problem, add its key row numbers and claims. If the pick hinges on what breaks in real use and no table exists, run `/community-research` first.

## 2. Run one analyst (never parallel)
Spawn exactly one `analyst` agent (`mak-kit:analyst` when installed from the plugin) per /analysis call. If several decisions are open, put them all in that one brief (one section each) so the analyst reuses sources across them; never run analysts in parallel. Cap: about 15 sources in total. Don't research the same thing yourself while it runs.

## 3. Turn the result into a decision
- If the evidence clearly favours one option and it is the user's default, state it in one line and move on.
- Otherwise ask the user with AskUserQuestion: the analyst's pick first with "(Recommended)", each option's description = its fit + risk + one source domain.
- Keep the analyst's table for the README "Decisions" section: one row per decision, with a link.

## Budget
One Claude Pro plan - small usage: one analyst ≈ one decision. Skip analysis for choices the brief or the user's default already settles.
