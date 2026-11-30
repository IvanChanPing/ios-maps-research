# Findings and reproducibility format

Each `research/TASK-ID/` must contain `task.md`, `findings.md`, `verification.json`
and the raw outputs/scripts required to check its claims. Use the existing
[contribution template](../templates/contribution.md).

For every claim record:

| Field | Required meaning |
|---|---|
| claim_id | Stable ID, e.g. RE-001-C1 |
| statement | Precise observation or inference |
| status | observed / derived / hypothesis / refuted / unresolved |
| source | Pack, relative file, SHA-256, build, image, address and evidence ID |
| procedure | Exact tool/version/arguments and input files |
| result | Actual output path and relevant location; expected versus observed |
| coverage | Examined functions/inputs and missing scope |
| next | The evidence or test that would settle the remaining question |

`verification.json` must contain `task_id`, `target_sha256`, `base_commit`,
`criteria` (one object per acceptance criterion with status and evidence paths),
`commands` (command, exit status, output path), and `remaining`.
Statuses are `pass`, `fail`, `not_run` or `incomplete`. Do not omit a criterion.

Copy [verification.json](../templates/verification.json) as a starting format.
Replace placeholders with measured identities. Each `commands` entry has exactly
these required keys: `command` (string), `exit_status` (integer), and `output`
(path string). Each criterion has `status` and `evidence` (array of path strings).
Paths are relative to the contribution directory and must resolve to existing,
nonempty files inside the checkout. Preserve relevant raw outputs with the
contribution; do not rely on a private temporary file that reviewers cannot fetch.
The required criterion IDs are also in [tasks.json](../artifacts/tasks.json).
Format validation does not prove that a claimed result is correct.

Keep raw tool outputs unchanged. Put explanatory names, reconstructed structs,
field diagrams and technical reasoning in separate files. Large outputs may be
release assets with immutable hashes and an explicit retrieval command. An
unreadable, truncated, missing or expired source must remain a visible limitation.

Function coverage states are distinct: located; pseudocode exported; behavior
mapped; compared on declared inputs; independently reviewed. None implies all
the others. A merged negative finding is useful knowledge, not a completed decoder.

Next: [SUBMIT](SUBMIT.md). Reviewers also read [REVIEWING](REVIEWING.md).
