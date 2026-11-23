---
name: handoff
description: Write NOTES.md so work can continue on another device or in a fresh session — done, in progress, next, decisions. Use when the user says "handoff", "hand over", "save progress", "switching device", "I'm stopping", "wrap up", or context is getting long and a /clear is coming. Also use at the start of a session when NOTES.md exists and the user says "continue" or "resume".
---

# Handoff via NOTES.md

One Claude Pro plan - small usage. NOTES.md plus small commits lets any device, or any tool, pick up the work after `/clear`.

## Writing (stop / switch / before /clear)
1. Overwrite `NOTES.md` at the repo root. Max 30 lines:
   ```
   # Handoff — <YYYY-MM-DD HH:MM> — branch <name>
   ## Goal
   <one line>
   ## Done
   - <item> (<commit sha>)
   ## In progress
   - <item>: <exact state, file:line>
   ## Next
   1. <first concrete step>
   ## Decisions
   - <decision> — <reason ≤12 words>
   ## Gotchas
   - <thing that cost time, e.g. port, env var, flaky test>
   ```
2. Commit the finished work in small commits by concern, then commit `NOTES.md` on its own: `chore: handoff notes`.
3. Ask before pushing (AskUserQuestion: push now (Recommended when switching device) / don't push).
4. Tell the user: "Safe to /clear. Resume with: read NOTES.md and continue."

## Resuming
1. Read `NOTES.md`, then check it against `git log --oneline -10` and `git status`. If they disagree, trust git and say what differs.
2. State the next step in one line and start it.

## Before a PR
`NOTES.md` must not land in the PR. Remove it in a last commit (`git rm NOTES.md`) or keep it out of the branch. The `pre-pr` skill checks this.
