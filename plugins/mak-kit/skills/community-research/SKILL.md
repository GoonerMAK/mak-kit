---
name: community-research
description: Find what real people say about a problem — how they set something up, what broke, what fixed it — by reading the top threads on Reddit, Hacker News, GitHub issues and discussions, Stack Overflow, Hugging Face, YouTube, V2EX, X, Facebook, Instagram and other public forums. Runs the `community-research` subagent (Sonnet, high effort) so the main context stays small. Use when the user says "what do people say about", "how do people do X", "has anyone hit this error", "search Reddit", "find discussions about", or needs practitioner experience rather than official docs.
---

# Community research

Use `/analysis` to pick between known options. Use this to learn how people actually run or fix something. Chain them when the options are not known yet: research first, then analysis.

## 1. Frame the question (main model, no tools)
Write a brief for the subagent, ≤120 words:
- The problem in the user's own words, in one or two sentences.
- The exact error text, if any.
- Tool, model, version and OS involved.
- The outcome the user wants.
- Platforms to skip, if the user named any.

Strip names, repos, paths and secrets from the brief. The subagent sends it to outside search services.

## 2. Run one agent (never parallel)
Spawn exactly one `community-research` agent (`mak-kit:community-research` when installed from the plugin) per call. Put every related question in that one brief so the agent reuses threads across them. Do not search the same topic yourself while it runs.

## 3. Hand back the evidence
- Show the agent's table as returned: all rows, no regrouping, no dropped rows.
- Then give 2–4 lines of read-out that point to row numbers: where reports agree, where they conflict, what stays unsolved.
- Pass on its "Not covered" and "Unverified" lines.
- If a decision is still open, ask with AskUserQuestion: each option's description = its supporting row numbers and the main objection.

## Budget
One Claude Pro plan - small usage: one run reads about 30 threads, so spend it on a real problem. Skip it when the official docs or one quick search already answers the question.
