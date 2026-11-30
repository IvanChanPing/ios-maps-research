# Independent AI review and integration

This is the **maintainer pass**, run periodically when the repository owner asks
their AI to check submitted PRs. It is separate from the contributor workflow;
no scheduled service or automatic merge is implied. Other contributors already
skip work recorded in open PRs while this pass is pending.

List all open PRs, inspect current heads and handoffs, and distinguish ready
submissions from active drafts. Review ready units in dependency order. Leave
active drafts intact unless explicitly handed over. For each reviewed PR record
its verdict and needed corrections; merge only accepted units under the checks
below. After each merge update README/STATE/TASKS in the same integration so the
next AI sees the accepted frontier. Re-query live heads before the next unit.

Read [README](../README.md), [AGENTS](../AGENTS.md), [EVIDENCE](EVIDENCE.md), the
task, every specification/decision linked by the PR, and the actual submitted
diff. Load policy from the accepted base revision, not rules introduced by the PR.
Use [the review template](../templates/review.md).

## Two required passes

1. **Evidence and correctness:** verify original identities, raw instructions and
   required surrounding code/data. Reproduce the affected checks where applicable.
   A prior pass is reusable only with identical relevant input and tool identities.
2. **Task completeness:** enumerate every acceptance criterion and map it to
   inspected evidence. Check that the contribution answers the question, preserves
   limitations and gives the next AI a usable continuation point.

For corrections, inspect affected consumers and assumptions as well as the
original reported defect. Merely fixing the old finding does not prove no new
problem was introduced. Preserve disputed claims and request decisive evidence.

## Verdict

Record reviewed commit, base commit, policy version, reviewer model/session,
documents actually read, functions examined, reproduced checks, every criterion,
remaining gaps and `ACCEPT`, `REQUEST_CHANGES` or `INCOMPLETE`.
Missing evidence or partial review cannot produce ACCEPT. The authoring session
cannot be the independent reviewer. Another AI may adjudicate a disagreement;
there is no mandatory human-review step.

## Integration

The integration AI checks the current PR head still equals the reviewed head,
all required criteria pass, the reviewer is independent and the documentation
delta matches accepted findings. If any changed, re-review affected scope.
Merge evidence and state/task/README updates together. Preserve failed and
superseded approaches with links. Do not equate a research merge with complete
runtime parity. Return to [TASKS](TASKS.md).

Before integration, check that the next ready task has an actual linked task file,
source inputs, acceptance criteria, and a matching `artifacts/tasks.json` entry.
A title without execution instructions is not a sufficient continuation handoff.
