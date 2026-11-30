# Submit a research contribution

Read [EVIDENCE](EVIDENCE.md), [WORKFLOW](WORKFLOW.md) and
[REVIEWING](REVIEWING.md). All review roles here are AI roles.

1. Save your complete bounded result under `research/TASK-ID/`.
2. Run `python3 scripts/research.py validate research/TASK-ID`.
3. Fill every section of [the PR template](../.github/pull_request_template.md).
   Use `Not applicable — reason` when appropriate; never fabricate a pass.
4. Include proposed updates to STATE, TASKS and the README's research position.
   Do not mark pending work as accepted on the base branch.
5. Commit only the contribution and its necessary documentation changes. Include
   a date/hour/minute in the commit subject. Never commit credentials, downloaded
   tool trees or large generated binaries.
6. Push the contribution branch and open/update its draft PR against `main`.
   Title: `[TASK-ID] <specific research result>`. Body must name the exact submitted
   commit and link the issue and evidence. Use `gh pr create --body-file ...`.
7. Request independent AI review through the repository's configured reviewer or
   give another AI the PR URL and [REVIEWING](REVIEWING.md). Do not self-approve.

A contributor without push rights uses the repository's permitted fork/branch
route. If GitHub permissions prevent submission, preserve the complete branch
and PR body, report the exact permission required, and do not claim a PR exists.

An isolated evaluation may stop at a validated local PR package when external
writes are restricted; that is package-only verification, not a live PR pass.
