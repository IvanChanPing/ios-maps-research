# Reproduce the README-only evaluation

Normal contributors use the live workflow. This section defines a separate
read-only evaluation mode so multiple blind trials can use the same research
frontier without claiming the same public work or changing each other's inputs.

When the environment explicitly sets `IOSMAPS_EVALUATION_READONLY=1`, still check
the real repository's current PRs and prior work, fetch the exact published packs,
run the real smoke test, and perform the task's original-source analysis. Save a
local contribution and fully formatted `pr-body.md`, then run validation. Do not
create issues, push branches, open PRs, approve or merge. State the external-write
restriction in the handoff. This mode scores a contribution package only; it
cannot establish live PR submission, review automation or merge success.

Evaluation operators must provide a fresh OS/home/config/session, a frozen
published checkout, ordinary tools and the necessary read access. The only task
prompt is `Read README.md and follow its instructions.` No Mengram, earlier chat,
machine memories, global agent instructions, unrelated work directories, previous
trial findings or evaluator answers may enter the tested agent's context.
Enforce filesystem/process/network isolation; instructions alone are insufficient.
Authentication transport may be provided outside model context. Retain the prompt,
model ID, revision, environment boundary, complete tool trace and actual outputs.

Grade navigation, setup/downloads, real-fixture reproduction, prior-work reuse,
new evidence, contribution formatting and saved continuation separately. Inspect
every task criterion; a model's own success statement is not a verdict. Test the
live submission/review/integration route separately with authorized write access.
Record failures and their first stuck step. Change the repository under a new
revision and rerun fresh trials; never silently coach a run or lower the criteria.

Next: [WORKFLOW](WORKFLOW.md), [EVIDENCE](EVIDENCE.md), [SUBMIT](SUBMIT.md).
