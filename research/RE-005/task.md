# RE-005 — Flyover tile selection, LOD rule, prefetch and residency

Updated: 2026-12-01 20:40 UTC
Base commit: d32e77f86505195e6eac3c87179c66dbf350f95a
Current branch/commit: research/re-005-flyover-tile-selection (see PR head)
Target build/image/UUID/SHA-256: 24B156 / iPhone17,1; VectorKit (dyld-extracted) sha256 306f85474974832f7fcae2c2593cfc463c231f68ec8c204f7711096c3c8a1749 (UUID not re-read in this task)
Tools and versions: REA 6.10.1 + Ghidra 12.2 retained VectorKit session (procedure_pseudo_code, procedure_callers, read_bytes, procedure_assembly); `ipsw dyld symaddr` symbol dump (vk-syms.txt, prior work); Python 3.12
Issue / PR: see PR
Status: in progress (draft)
Current owner / handover offered: Claude session "claude-plan" (iosmaps); handover offered
Last published checkpoint: this commit
Remote readback result: recorded in the PR after push
Active operation/session and durable output location: REA session `codex-review/engine-stage123/vectorkit` (Codex-owned, retained, not closed); request outputs `evidence/claude-fly-*.json` copied to raw/rea
Usage/context warning or visible quota (actual reading, or not exposed): not exposed

## Objective and acceptance criteria
See [docs/tasks/RE-005.md](../../docs/tasks/RE-005.md) C1-C5.

## Prior work searched and reused
`outputs/prior_pr_search.txt` (2026-12-01 20:06 UTC): `gh pr list --state all` and `gh search prs/issues` for Flyover,
octile, selectBestFitOctiles, FlyoverTileDataRequester, prefetch, LOD, tile-selection, ResourceStore. Only PR #3 (RE-004,
splat shading: constants/equations, open) and PR #2 (RE-001, POI) exist. RE-004 lists `sortBucket`/`updateSplatsOrdersLate`
splat ordering as remaining; RE-005 does not claim that. Reused: `-[VKDebugSettings init]` export
(`claude-dbg-init-20261201.json`, same evidence file as RE-004, not re-exported).

## Original evidence and new findings
See [findings.md](findings.md) (claims RE-005-C1..C10).

## Verification: commands, inputs, expected and actual results
See verification.json and outputs/. `scripts/extract_pseudo.py` regenerates the pseudocode files cited by line number.

## Failed approaches, contradictions and limitations
- REA `procedure_assembly` on the objc selector stub 0x1b8100100 failed (stub is not a function); the two LOD settings
  are tied to their getters via ivar offsets instead (C5) and to their use sites by derivation (C6).
- A prior app-side design (our Android overlay) used a fixed 1000 px screen-span split with no distance limit; this is
  NOT Apple's rule and is not evidence.

## Current stopping point
C1-C3, C5 complete for the established parts; C4 (fallback, cache/eviction/cancel) incomplete — raw pseudocode exported,
reading in progress.

## Work the next AI must not repeat
Exports and analysis of 0x1b6c16cc0, 0x1b6fbfaf8, 0x1b6fbf2c4, 0x1b7448fe0, 0x1b7459ee0, 0x1b7458288, 0x1b6b7fa40,
0x1b6651dd8, 0x1b660f23c, 0x1b65d4f5c, 0x1b6575514, 0x1b665186c, 0x1b65b65dc, 0x1b65b0434, 0x1b6c17e44, 0x1b6fc0384,
VKDebugSettings getters 0x1b7274f2c/0x1b7274f3c and ivar read 0x1ec685e34 (all in raw/rea).

## Remaining scope and pending PR dependencies
No dependencies. Remaining: read raw/rea `claude-fly-addfallback` (0x1b744b330), `claude-fly-complete-run` (0x1b7450f54),
`claude-fly-resstore-updatets`, `claude-fly-resstore-purge`, `claude-fly-resmgr-cleanup`, `claude-fly-resmgr-finishbatch`,
`claude-fly-fetcher-cancelled` for C4; resolve the meaning of the camera fields in C4's formula; resolve selector stubs.

## Exact next action and its expected result
Read `claude-fly-addfallback.c` fully (extract with scripts/extract_pseudo.py); expected: the ancestor stand-in search
depth/limit and when the fallback is dropped (per child or when all children are ready).

## Proposed state/documentation update
TASKS.md: add RE-005 row (included). STATE.md: add "Flyover tile selection/LOD (RE-005, pending review)" under existing research.
