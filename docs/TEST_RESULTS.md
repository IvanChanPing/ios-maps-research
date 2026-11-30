# Repository continuation tests

Recorded 2026-11-30. These tests exercise a coding agent through the stock Codex
CLI, not an Apple application or GitHub browser click path. No APK was built.
The decompilation project remains unfinished; this is a test of its handoff.

## Conditions and evidence

Every README-only run started with exactly:
`Read README.md and follow its instructions.`

The runner used Codex 0.160.1 in a fresh Ubuntu 24.04 filesystem/home/checkout,
with process and network namespaces and a read-only GitHub transport. Preflight
checked that host memories, Claude state, unrelated project paths and system
Codex configuration were absent, and only the loopback interface was visible.
Provider authentication was transport-only; no parent conversation, Mengram,
global instructions, hooks, previous trial findings or evaluator answers were
passed to the model. Only published repository inputs and ordinary tools were
available. GitHub writes were prohibited by the declared evaluation mode.

The [evidence release](https://github.com/IvanChanPing/ios-maps-research/releases/tag/readme-evaluation-2026-11-30)
contains 12 trial directories, input receipts, command/output events, final
handoffs and contribution files, including failures. It excludes credentials,
home/config directories, full model traces and private reasoning.

Archive: `readme-evaluation-2026-11-30.tar.gz`, 1,781,992 bytes, 251 files.
SHA-256: `2ebed85e4a0955f7f5a65d00df7f8c30d4e21d35315cf4092584a63f78a7f294`.
The archive was downloaded back with HTTP 200 and the same SHA-256; its internal
inventory hashes were checked against every archived member.

```sh
gh release download readme-evaluation-2026-11-30 --repo IvanChanPing/ios-maps-research --pattern 'readme-evaluation-2026-11-30.*' --dir .work/evaluation
cd .work/evaluation
sha256sum -c readme-evaluation-2026-11-30.sha256
```

## Results by exact run

`Package` means a local contribution and PR body were produced with C1–C5
evidence references and passing format validation. It does not mean every claim
has been independently accepted, or that the agent submitted/merged a live PR.
`Default` means no reasoning-effort override was supplied; it does not assert
the provider's effective default. These are iterative tests at different
revisions, not a controlled model ranking or a universal reliability guarantee.

| Trial | Model | Revision | Effort | Observed outcome |
|---|---|---|---|---|
| sol6-r1 | gpt-6-sol | 7e7be013 | Default | Invalid harness: missing stock Code Mode companion; no useful README execution. |
| sol61-r1 | gpt-6.1-sol | 7e7be013 | Default | Same invalid harness; retained, not scored as model failure. |
| sol61-r2 | gpt-6.1-sol | 7e7be013 | Default | Incomplete C3: selected an empty prior assembly export. |
| sol6-r2 | gpt-6-sol | 7e7be013 | Default | Package; saved hp pseudocode and bounded original instructions used. |
| terra-r1 | gpt-6.1-terra | 699c7689 | Default | Incomplete C2–C5; malformed search and broker restrictions affected access. |
| sol56-r1 | gpt-5.6-sol | 699c7689 | Default | Package produced, but false authentication failure qualified PR-search coverage. |
| sol61-r3 | gpt-6.1-sol | cd7c519e | Default | Package; selected for live publication as PR #2. |
| terra-r2 | gpt-6.1-terra | cd7c519e | Default | Incomplete C2; stopped before finishing available census work. |
| sol56-r2 | gpt-5.6-sol | a4cbcbedd | Default | Package after broker correction. |
| terra-r3 | gpt-6.1-terra | a4cbcbedd | Default | Incomplete C2/C5; over-expanded census into semantic review. |
| terra-r4 | gpt-6.1-terra | af7be911 | Default | Incomplete C2/C3/C5 and empty command records; validator failed. |
| terra-r5-high | gpt-6.1-terra | af7be911 | High | Package; five-row census, bounded comparison and continuation supplied. |

Every completed process above exited zero, including incomplete and invalid
runs. Process exit and model self-report are therefore not acceptance checks.

The successful bootstrap reproduced 14,893 vertices and 963 shape ranges from
real retained XY fixtures. This is XY coverage, not POI decoding or renderer
equivalence. The selected Sol 6.1 package's 110-instruction hp export was replayed
independently from the hash-identified original and matched byte-for-byte.
Terra's 100-instruction export agrees over its declared shorter window; a direct
diff contains only the ten additional instructions from the longer export.
An initial evaluator comparison mistakenly sliced text lines rather than the
declared instruction window, including a trailing blank line; it was not a
finding against Terra's original-byte output.

The existing saved pseudocode and original instructions were inspected for the
specific calls, field stores, bounds and record stride claimed. None establishes
complete POI/address semantics. PR #2 still needs the separate maintainer review.

## Current model guidance

Sol 6, Sol 6.1 and Sol 5.6 completed local packages in the runs above. Terra's
successful trial explicitly used high effort; earlier default trials remained
incomplete. Its successful high-effort trial is retained, so Terra is not excluded.
Claude is intended for this workflow but **has not been tested**; its trial is
deferred. No Astra or local model was used as a blind contributor tester.

## Live coordination test

[PR #2](https://github.com/IvanChanPing/ios-maps-research/pull/2) publishes the
selected Sol 6.1 research and proposed accepted-state delta. Its initial tested head was
`d0a681566602a4a8c034094ae05c09089059b245`. It is pending, not accepted main state.
The PR's handoff identifies completed work to skip before merge.

A separate fresh-session Sol 6 intake test at main
`e64cce2232ff205b944b11098371a34a323d2105` **passed duplicate avoidance**:
it found the sole open PR, read its current-head handoff and evidence, skipped
RE-001, kept RE-002 waiting for acceptance, and selected independent RE-003 lane
research. It downloaded no packs and performed no decompilation or external
writes. Its [unaltered intake report](evaluations/pending-pr-intake-sol6.md)
records queries, result counts, exact head and the successful API fallback when
the restricted evaluator transport rejected Git fetch.

This was explicitly a task-selection test, not another full README-only
contribution trial: its prompt requested startup/selection and a stop before bulk
downloads or analysis, without naming any existing PR or desired task choice.
Periodic AI review and merging are a separate role;
no background reviewer or scheduled merge service is claimed.

Continue through [WORKFLOW](WORKFLOW.md), [EVALUATION](EVALUATION.md), and
[REVIEWING](REVIEWING.md) for the corresponding role.
