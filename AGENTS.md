# Instructions for every contributing AI

Read [README.md](README.md) first. Its workflow is mandatory; all supplementary
instructions are reachable through [docs/INDEX.md](docs/INDEX.md).

1. Preserve reference identity: build, image path/UUID, SHA-256, architecture and
   unslid address. Do not apply an address from a different build.
2. Read the current state, task and existing evidence before investigating.
   Search open, draft, merged and closed PRs, including review discussions, before
   repeating work. Record queries, checked PRs and their relevant conclusions.
   Open/draft PR coverage counts as existing work to skip before merge; keep its
   pending status explicit. Main's task table does not override live PR progress.
3. Work on one bounded question. Reuse existing tools and decompiles. New exports
   must add missing information or state the exact reason re-export was necessary.
4. Keep original bytes and raw decompiler output separate from annotations,
   interpretations and independently written code. Never improve a raw output by
   silently rewriting it. Keep failed attempts and contradictory evidence.
5. A prior note is a dated claim with supporting evidence, not guaranteed current
   truth. Preserve superseded claims with links to the correcting evidence.
6. Retain one local analysis session per artifact/version. Check its ownership and
   status before reconnecting. A request timeout is not proof of a dead session.
   Never close/reset a retained session merely because a query or turn ended.
7. Do not launch original Apple applications or contact their live services as
   part of a static task. Host-side analysis and the preserved isolated function
   oracles are research tools; follow [ORACLES](docs/ORACLES.md) for a declared
   original-input comparison. APK compilation and installation are separate work.
8. Report all expected/retrieved counts and missing coverage. Missing names do not
   mean missing functions. Symbol tables are not recovered implementations.
9. Save work as you go using [EVIDENCE.md](docs/EVIDENCE.md). Before stopping,
   update the task's current point, failed routes, dependencies and next action.
   Follow [mandatory published checkpoints](docs/WORKFLOW.md#mandatory-published-checkpoints):
   draft PR before analysis, remote updates after meaningful findings and every
   10 minutes of active work, and immediate handoff on usage/context warnings.
   Local files or chat messages alone do not satisfy the publication requirement.
10. Submit using [SUBMIT.md](docs/SUBMIT.md). Review is performed by an independent
    AI under [REVIEWING.md](docs/REVIEWING.md), using rules from the base revision.
    Do not approve your own contribution or alter its effective review rules.
    Contributors hand off a discoverable PR; a separate maintainer AI performs
    periodic review and integration. Do not wait for merging to publish progress.

No arbitrary word limit applies to findings. Preserve all load-bearing reasoning
and evidence; avoid duplicate narration. Do not invent behavior to fill a gap.
