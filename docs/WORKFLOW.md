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

## Mandatory published checkpoints

Do not wait until a task is complete to give the repository its findings.

1. **Before new analysis:** commit the initial task record with scope, input
   identity, prior-work search, owner and next action; push the branch and open
   its draft PR. Link the record from the PR. Unfinished criteria stay incomplete.
2. **During work:** publish after each meaningful finding, failed approach or
   change of direction, and at least every **10 minutes of active work**, whichever
   comes first. Check elapsed time at tool boundaries. If an update is due,
   publish before starting another operation. Update the same PR, not a new one.
3. **Before a long operation:** publish the current checkpoint first. Record the
   command/request, input identities, output/log destination and session ownership
   needed to reconnect. Use durable tool output rather than chat-only output.
   While an asynchronous operation continues, publish available progress at the
   same cadence. If an indivisible tool blocks interaction beyond 10 minutes,
   record that limitation beforehand and publish immediately when control returns.
4. **Before allowance or context exhaustion:** reserve enough remaining capacity
   to save, commit, push and verify a handoff. At the first usage/low-budget warning,
   before compaction or a planned session switch, or when visible remaining quota
   reaches 20%, publish immediately and do not start another long investigation.
   Record the provider's actual warning or reading; never invent a quota estimate.
   If quota is not exposed, the regular cadence still applies: do not wait for a
   warning that may never arrive.
5. **At each checkpoint:** save new notes, raw evidence, commands and observed
   results to the branch, with hashes/retrieval instructions for large artifacts.
   Upload completed large outputs or independently usable chunks rather than
   postponing all evidence until a final bulk upload. Update `task.md` and the PR's
   **Progress for the next AI** section with UTC timestamp, published commit,
   completed coverage to skip, unfinished/untested coverage, failed attempts,
   active session/output locations, dependencies, and the exact next command plus
   expected result. Distinguish observed findings from hypotheses.
6. **Verify publication:** confirm the remote branch/PR head matches the pushed
   commit and the PR handoff and evidence links can be read back. A local commit,
   queued upload or chat summary is not a published checkpoint. If upload fails,
   keep the local checkpoint, record the exact failure, and prioritize restoring
   publication before expanding research. Never describe unpublished evidence as
   available to the next AI.

Partial checkpoints are expected and remain drafts; a failing or incomplete
validation result must be recorded, not hidden or used to postpone preservation.
Only mark the PR ready when its bounded acceptance criteria and applicable checks
are complete. These are contributor requirements, not an installed background
uploader or a guarantee against an abrupt provider cutoff. Frequent publication
keeps the most recent successful checkpoint available if that cutoff happens.

If `IOSMAPS_EVALUATION_READONLY=1` is explicitly set, follow the
[evaluation protocol](EVALUATION.md): inspect live PRs, but record your scope and
PR body locally without external claims or writes. This is not a live PR pass.
In that restricted mode, use the same checkpoint cadence locally and label each
checkpoint unpublished; never bypass the evaluator's external-write restriction.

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
