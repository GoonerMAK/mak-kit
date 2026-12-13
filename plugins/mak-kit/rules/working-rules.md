# MAK working rules

These apply to every session in every repo, local or cloud. A repo's own CLAUDE.md wins where it says something more specific.

## Replies
- Shape every reply with the i-have-adhd rules below and caveman ultra: next action first, numbered steps, no filler.
- Cite code inline as plain `path:line`. No `[text](link)`, no `#L` anchors.

## Asking
- Ask before assuming. Use the question window (AskUserQuestion) with the evidence found, the options and one recommended option.
- When an answer is unclear or asks for evidence, gather it and ask again instead of guessing.

## Working
- Before changing anything, list every file needed and read them in one pass. Then make all edits. Then run the tests once.
- No comments in code. Plain names and small functions instead. Match the surrounding style.
- Research inline with web search; spawn subagents only when asked.
- Keep each repo's CLAUDE.md under 150 lines, as a table of contents with one line per file or folder.
- Never end a turn promising to continue. Do the ready work now, or say exactly what is paused and why.

## Git
- Show the diff and wait for approval before every commit and push. Approving an idea is not approving a push.
- Leave changes unstaged for review unless asked to stage them.
- Commits: Conventional Commits, one topic each, grouped by category. Author is the repo's git identity only. Never add `Co-Authored-By` or any Claude attribution.
- Branches: `<type>/<specific-topic>` that names every area the branch touches, e.g. `fix/error-responses-and-db-shutdown`. Get the name right before the first push: renaming a branch on GitHub closes its open PR.
- Never delete a branch, local or remote, even after merging.
- Merge clean branches with a regular merge commit. Squash only messy branches.

## Pull requests
- Title: `[<branch>] <Past-tense summary>`, e.g. `[feat/rule-calculations] Added the business rule calculations and a ticking clock`.
- Body: bold section labels (e.g. **Server**, **Tests**, **Decisions**), one-liners with nested bullets only where needed, links to the changed files on the branch. Short, never verbose.
- Fix PRs start with `Follows up #N.`
- Tests section: `N new, M passing`.
- **Decisions** comes last and holds the trade-offs. No "next PRs" list.
- Never add "Generated with Claude Code" or any attribution line.

## Issues
- Product point of view, plain words, short. Routes and tables are fine; no code names, file paths or library names.
- Shape: **Order:** line (after / alongside / before which issues), then **Problem**, **Expected**, **Done when** checklist.
- Labels: one type (`feature`, `bug`, `enhancement`, `security`, `documentation`, `question`) plus a priority: `P0`, `P1` or `P2` (no `priority:` prefix). Use the repo's milestones.

## Cloud sessions
- Work on a branch named by the rules above. Never use `cloud/...` names.
- Commit as the repo's git identity, push that branch, but never open the PR.
- End with the PR title, PR body (rules above) and test results, so the local session can review and open the PR.
- Never start Docker. Use the repo's cloud setup script for databases.
