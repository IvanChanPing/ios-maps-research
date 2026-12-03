# RE-007 — Preserve other sessions' iOS Maps REA discoveries

Updated: 2026-12-03 17:54 UTC
Base: `264ebb7b7b431100c278a79387088771eec26a99`
Branch: `research/session-findings-20261203`
Owner: Codex publication session; independent review handoff offered.
Reference: iPhone17,1 / 24B156 / VectorKit arm64e;
SHA-256 `306f85474974832f7fcae2c2593cfc463c231f68ec8c204f7711096c3c8a1749`.
UUID: retain source-specific identity in raw evidence; not re-extracted here.
Tools: Python standard-library tarfile/hashlib, Git, GitHub CLI, repository validator.
Status: publication package; underlying research remains pending review.

Published checkpoint: 2026-12-03 17:56 UTC —
[PR #6](https://github.com/IvanChanPing/ios-maps-research/pull/6), evidence-bearing
commit `75e352cef4b909abf06ff5bdda2f3c5d7a479d7f`. Remote head and findings bytes
checked; release returned HTTP 200 with matching full SHA-256. Publication
criteria C1–C4 are complete; independent native semantic review remains pending.

## Objective and acceptance criteria

Publish existing discoveries requested by the user. C1–C4 are defined in
[the task](../../docs/tasks/RE-007.md); no new native analysis or app changes.

## Prior work searched and reused

Reused saved publication/coordination memories and session evidence. All-state,
paginated GitHub PR and issue snapshots are saved here. Four PRs (#2–#5) exist,
all open, covering POI readers, splat shading, tile selection and texture upload.
Their bodies and exact heads, reviews and discussion snapshots are preserved.
New evidence is indexed in [findings](findings.md), without repeating decompiles.

## Verification

The selected 15 collections and recursively referenced retained evidence yielded
1,922 distinct source files and 1,922 verified archive members, with zero missing
references. Each source and archive member is bound by SHA-256 in `manifest.json`.
`receipt.json` records actual counts, sizes and archive digest. The repository
validator checks the publication record, not native behavior.

## Failed approaches, contradictions and limitations

An initial administrative tool call was rejected for missing the required batch
inventory. Subsequent commands supplied the explicit inventory; no hook was edited.
One broad journal read exceeded tool output capacity; no claim here relies on
unseen journal text. The publication instead uses individually identified saved
reports and the complete byte-preserving evidence pack.
Provider truncations, unresolved native bindings and missing runtime validation
are retained in source reports. Original research tests were not rerun here.

## Current stopping point and exact next action

Publication handoff: independently review the evidence-linked claims and portable
archive. Continue native research only from the precise remaining boundaries in
each source report, after checking ownership and live PR updates.
Do not repeat the recovered exports, manufacture completion for building/address
recovery, or treat host Android checks as iOS runtime observations.

## Proposed state/documentation update

Add RE-007 to the task index as a publication record; do not mark any underlying
native task accepted. The existing README workflow and review policy are unchanged.
No active analysis operation was launched. Existing retained sessions are untouched.
Usage/context quota: not exposed.
