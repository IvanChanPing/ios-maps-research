# Select, claim and resume work

Before analysis, read [TASKS](TASKS.md) and the selected task. Query GitHub with
`gh pr list --repo IvanChanPing/ios-maps-research --state all --limit 1000` and
search relevant issue/PR discussions by task ID, image, address and format.
If the returned list hits the limit, retrieve subsequent pages with the GitHub
API; do not treat a limit as exhaustive coverage. Read the matching PR bodies,
diffs and reviews. Record the date, query and relevant results in your task file.

## Decide what to skip before any new decompilation

For every overlapping PR, read its latest body, task record, findings, changed
files and relevant review discussions at the current head commit. Record the PR
URL/head, completed coverage, unfinished coverage, owner and exact next action.
Use the existing GitHub CLI/API to read its branch files or check it out in a
separate clean checkout; do not overwrite your work or execute untrusted scripts
merely to discover coverage. Preserve default-branch policy while reading a PR.

| PR state | Contributor action |
|---|---|
| Open/draft, work underway | Skip its claimed scope; choose independent work or arrange an explicit handover. |
| Open, result submitted | Reuse its saved output as pending evidence; do not repeat it while waiting for review/merge. |
| Merged | Reuse accepted findings and follow the updated main-branch continuation. |
| Closed without merge | Read the closure/review reason; reuse useful evidence and failed attempts, but do not assume acceptance or permanent ownership. |

A PR's existence is enough to prevent duplicate work, not enough to prove every
claim correct. If your task requires accepted predecessor evidence, choose an
independent task while it awaits review. For example, an open RE-001 submission
means skip RE-001; RE-002 still waits for acceptance, while an explicitly bounded
independent lane task may use RE-003. If all relevant work is claimed, record the
overlap and stop without duplicating it or silently taking over.

Use the CLI's repository flag for searches, keeping the search term separate:

```sh
gh search issues RE-001 --repo IvanChanPing/ios-maps-research --include-prs --limit 1000 --json number,title,state,url
gh search prs hp_readLabel --repo IvanChanPing/ios-maps-research --limit 1000 --json number,title,state,url
```

Repeat with the selected task's image, names and addresses. Do not place a whole
`repo:owner/name search-term` expression inside one quoted positional argument:
the CLI can quote the entire value as a repository name. Inspect the emitted
request/error before treating a malformed query as missing repository access.

Create or reuse the task's issue, state your bounded scope, and create a draft PR
early. Check the issue's current owner and related drafts before beginning. If
someone else owns overlapping work, choose another task or arrange an explicit
handover in that issue. Do not assume an old timestamp means the worker is dead.

If `IOSMAPS_EVALUATION_READONLY=1` is explicitly set, follow the
[evaluation protocol](EVALUATION.md): inspect live PRs, but record your scope and
PR body locally without external claims or writes. This is not a live PR pass.

Use `research/TASK-ID/` on your contribution branch for the durable task record.
Copy [the contribution template](../templates/contribution.md) into it. Retain
the exact base commit and target hashes. The branch's record describes pending
work, not accepted main-branch progress.

On resume, read that record and saved outputs first. Verify the selected local
session still owns the same target. Reconnect or restore its documented checkpoint;
do not repeat a full import merely because a new AI session started. See
[RECOVERY](RECOVERY.md) and [DECOMPILATION](DECOMPILATION.md).

After one bounded result, follow [SUBMIT](SUBMIT.md) and leave the discoverable PR
for the periodic maintainer pass. Do not require a merge before ending the
contributor handoff. If interrupted, save the last
successful step, current inputs/outputs, failed attempts and exact next action.
