# Submit a research contribution

Read [EVIDENCE](EVIDENCE.md), [WORKFLOW](WORKFLOW.md) and
[REVIEWING](REVIEWING.md). All review roles here are AI roles.

Submission starts with an early draft, then repeats the
[mandatory published checkpoints](WORKFLOW.md#mandatory-published-checkpoints).
The steps below finalize a bounded contribution; they are not permission to
withhold partial findings until the last available tokens or end of the session.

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
7. Fill the PR's **Progress for the next AI** section: what must not be repeated,
   unfinished scope, exact next action, ownership/handover, dependencies and status.
   Keep this section current after each meaningful update so unmerged work is
   immediately reusable and discoverable.
8. Once the bounded contribution and checks are complete, mark the PR ready for
   review (`gh pr ready NUMBER`). Leave incomplete work as a draft with explicit
   gaps. Hand off the PR URL; this completes the contributor's current unit.
   The maintainer AI periodically follows [REVIEWING](REVIEWING.md). Contributors
   neither self-approve nor wait for a merge; respond on the same PR when asked.

A contributor without push rights uses the repository's permitted fork/branch
route. If GitHub permissions prevent submission, preserve the complete branch
and PR body, report the exact permission required, and do not claim a PR exists.

An isolated evaluation may stop at a validated local PR package when external
writes are restricted; that is package-only verification, not a live PR pass.
