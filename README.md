# mak-kit

My Claude Code workflow as one plugin, so any machine gets the same setup.

## Install on a new machine

In Claude Code:

```
/plugin marketplace add GoonerMAK/mak-kit
/plugin install mak-kit@mak-kit
```

The repo is private, so the machine needs GitHub access first (`gh auth login`, or Git credentials that can read the repo).

Then, once per machine, add the user-level rules and settings:

```bash
git clone https://github.com/GoonerMAK/mak-kit.git
bash mak-kit/extras/setup.sh
```

Restart Claude Code after both steps.

## What's inside

| Skill | Use |
|---|---|
| `/intake` | Paste a brief. Asks every open decision as multiple choice, recommended option first. Writes `decisions.md` (TL;DR) only if asked |
| `/analysis` | One `analyst` agent (Sonnet, high effort) compares options with web + Reddit evidence and returns a table and a pick |
| `/pre-pr` | Manual only. Checks → `/simplify` → deslop → local / deployed / both verification → E2E screenshots → optional CodeRabbit |
| `/handoff` | Writes `NOTES.md` (done, in progress, next, decisions) and commits it so another session or device can continue |
| `/visual-recap` | Manual only. Visual summary of a diff, kept local by `AGENT_NATIVE_PLANS_MODE=local-files` |
| `deslop` | Strips AI-looking code from a diff |
| `typescript-best-practices` + 2 principle skills | TypeScript rules, loaded on `.ts` work |
| `react-best-practices` | Vercel's React and Next.js performance rules |

Agent: `analyst`, used by `/analysis`. One per call, never in parallel.

`extras/` holds what a plugin can't set: two lines for the user-level `CLAUDE.md`, and the visual-recap env var.

## Test-day flow

1. Paste the brief, run `/intake`.
2. Say "go", build.
3. About 15 min left: `/pre-pr`, choose Local only.
4. Optional: `/visual-recap` and README screenshots.

## Updating

Change a skill here, bump `version` in `plugins/mak-kit/.claude-plugin/plugin.json`, push. On other machines run `/plugin marketplace update mak-kit`.

## Sources

| Skill | From | License |
|---|---|---|
| intake | Adapted from [mattpocock/skills `grilling`](https://github.com/mattpocock/skills) | MIT |
| visual-recap | [BuilderIO/skills](https://github.com/BuilderIO/skills) | MIT |
| deslop, typescript-best-practices, principle-* | [irg1008/cstack](https://github.com/irg1008/cstack) | MIT |
| react-best-practices | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills) | MIT (per skill metadata) |
| analysis, pre-pr, handoff, analyst | Mine | — |
