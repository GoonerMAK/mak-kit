---
name: pre-pr
description: Quality gate before a PR or a hand-in — computer checks, /simplify, deslop, then local and/or deployed verification with E2E proof screenshots, then an optional CodeRabbit review. Run only when the user types /pre-pr.
disable-model-invocation: true
---

# Pre-PR gate

Run the steps in order. Stop at the first failure, fix it, rerun that step.

## 1. Computer checks (always)
Detect the project's own scripts (`package.json`, `pyproject.toml`, `Makefile`) and run what exists: typecheck → lint → unit tests → build. Use the repo's commands, never invented ones. A step that doesn't exist is reported as "none", not created, unless the user asks.

If `NOTES.md` (from the `handoff` skill) is in the branch diff, remove it with `git rm NOTES.md` before opening the PR.

## 2. Clean the diff (always)
1. Run `/simplify` on the changed code.
2. Run the `deslop` skill on the same diff.
3. Rerun step 1 if anything changed.

## 3. Verification stage — ask first
Both stages cost tokens. Ask with AskUserQuestion which to run, recommending by risk:

| Option | Recommend when |
|---|---|
| **Local only** | No deploy target, or a timed test / take-home |
| **Deployed only** | Change is config / infra / env-specific and local already passed in CI |
| **Local + deployed** | Auth, payments, data migrations, anything user-facing in production |
| **Skip** | Docs-only or tiny refactor covered by unit tests |

Each stage uses whatever the project has, in this order: API tests (request → expected status + body), DB checks (query the rows the flow should have written), Playwright E2E on the main user flows. Deployed stage: same flows against the deployed URL (`BASE_URL`), plus the deployed logs (CloudWatch, Railway, Vercel, or `docker logs`) for errors during the run.

## 4. Proof screenshots (with E2E)
Follow the Expenditure pattern: each E2E spec ends with `page.screenshot({ path: 'screenshots/<flow>.png', fullPage: true })` after its final assertion, so a screenshot only exists when the flow passed. Link them in the README under "Screenshots". Don't screenshot failures into that folder; Playwright's `only-on-failure` handles those in `test-results/`.

## 5. Visual recap (optional)
Offer `/visual-recap` on the branch diff (local-files mode is the default via `AGENT_NATIVE_PLANS_MODE`; nothing goes to a hosted database). Useful for a hand-in reviewer.

## 6. CodeRabbit — ask first
After the PR exists, ask with AskUserQuestion:
- **Trigger review (Recommended for real PRs):** comment `@coderabbitai review` on the PR with `gh pr comment <n> --body "@coderabbitai review"`. Needed when auto-review is skipped (bot author, draft, or repo setting). Requires the CodeRabbit GitHub App on that repo; if `gh` shows no CodeRabbit activity on past PRs, say so instead of commenting.
- **Wait for auto-review:** the app reviews on open/push by itself.
- **Skip:** timed tests, private repos without the app.

When the review lands, read its comments with `gh api repos/<owner>/<repo>/pulls/<n>/comments`, fix the valid ones, and list the ones you reject with a one-line reason each.

## Report
≤6 lines: checks (pass/fail per step), what simplify/deslop changed, verification stage run, screenshots path, CodeRabbit status.
