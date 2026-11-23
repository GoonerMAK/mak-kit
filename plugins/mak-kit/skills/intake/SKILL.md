---
name: intake
description: Interview the user before building anything open-ended — a take-home or timed coding test, a new feature, a vague problem statement. Asks every open decision as multiple-choice questions with evidence, reasons and one recommended option, instead of assuming. Use when the user pastes a problem statement or brief, says "intake", "grill me", "ask me first", or starts a task whose requirements, stack or scope are not settled.
---

# Intake: ask, don't assume

Adapted from Matt Pocock's `grilling` skill. Goal: reach shared understanding of the problem before any code is written, fast.

## 1. Read the brief, then map the decision tree
List every decision the solution depends on: scope (must / should / skip), users and main flows, data and persistence, stack, architecture, auth, deploy target, testing level, deliverables (README, demo, screenshots), and time budget. Each decision may unlock others; that is the tree.

## 2. Find facts yourself
Facts are your job, decisions are the user's. Look up anything you can: read the repo, check installed tools (`node -v`, `docker -v`, `psql`), read docs. For a stack, library or architecture choice that needs outside evidence, run the `analysis` skill and wait only on the questions that depend on it.

## 3. Ask in rounds with AskUserQuestion
- The **frontier** = decisions whose prerequisites are settled. Ask the whole frontier in one round, up to 4 questions per call; send another call if more.
- Each question: 2–4 options, **recommended option first with "(Recommended)"**, and each option's description gives the evidence or reason (a fact, a constraint from the brief, a cost in minutes). The user can always type their own answer.
- Word each question so it stands alone; the user may see only the dialog.
- Never ask what the brief already answers. Never ask about a fact you can check.
- After each round, recompute the frontier and ask the next round. Stop when the frontier is empty.

## 4. Timed tests
If the brief has a time limit, the first round includes the time split (default for 105 min: 10 understand, 10 design, 60 build, 15 verify, 10 README) and the scope cut line: what gets dropped first if time runs short.

## 5. Record decisions only as a TL;DR
- Do not write a plan file unless the user asks.
- If a file is wanted, write `decisions.md` only: one line per decision, `**Decision** — choice — reason (≤15 words)`. No prose, no plan steps.
- When the user is done, say back the decisions in ≤8 bullets and wait for "go" before building.
