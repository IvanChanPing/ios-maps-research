# RE-004 — Flyover triangle-splat render path (alpha constants, lighting gate, compositing)

Updated: 2026-12-01 21:05 UTC
Base commit: d32e77f86505195e6eac3c87179c66dbf350f95a
Current branch/commit: research/re-004-flyover-splats (see PR head)
Target build/image/UUID/SHA-256: 24B156 / iPhone17,1; VectorKit (dyld-extracted) sha256 306f85474974832f7fcae2c2593cfc463c231f68ec8c204f7711096c3c8a1749; VectorKit.framework/default.metallib sha256 c86bd252cb76ad6d888e2bf906127fce1de75ee66497d49c0bf851cd001429e5 (UUIDs not re-read in this task)
Tools and versions: REA 6.10.1 + Ghidra 12.2 retained VectorKit session (procedure_pseudo_code, procedure_callers, xrefs, read_bytes); ipsw (`dsc disass`, `extract --files`); LLVM 18 `llvm-dis-18`; Python 3.12; Mesa llvmpipe GLES 3.0 (host check only); Unicorn oracle output reused from earlier work
Issue / PR: see PR
Status: ready for maintainer review (C4 partly incomplete, recorded)
Current owner / handover offered: Claude session 5zer (iosmaps); handover offered
Last published checkpoint: this commit
Remote readback result: recorded in the PR after push
Active operation/session and durable output location: REA session `codex-review/engine-stage123/vectorkit` (Codex-owned, retained, not closed); outputs copied to raw/rea
Usage/context warning or visible quota (actual reading, or not exposed): not exposed

## Objective and acceptance criteria
See [docs/tasks/RE-004.md](../../docs/tasks/RE-004.md) C1-C5.

## Prior work searched and reused
`outputs/prior_pr_search.txt` (2026-12-01): gh search prs/issues for splat, Flyover, metallib, R3D, alphaPreFactor → none;
only PR #2 (RE-001, POI reader) exists — no overlap. Reused: Codex's `FlyoverTileData` constructor pseudocode export
(raw/rea/codex-splat-soup-constructor-pseudo-20261201.json, not re-exported); the earlier Unicorn oracle of
`r3d_world_read_mem` (raw/oracle); nmt3325/apple-maps-r3d-research GPU notes (macOS metallib) as a pointer only — all
equations here are from the iOS 24B156 metallib.

## Original evidence and new findings
See [findings.md](findings.md) (claims RE-004-C1..C12).

## Verification: commands, inputs, expected and actual results
See verification.json and outputs/. Tile constants bit-equal to Apple reader on 3/3 tiles; 6 AIR functions extracted and
disassembled; stub targets resolved (_powf, boolForKey:, standardUserDefaults); host GLES check compiles/links all shaders,
glError 0.

## Failed approaches, contradictions and limitations
- REA has no `procedure_disassembly` tool (request rejected, "not advertised"); `procedure_assembly` exists but `ipsw dsc disass`
  was used for the 420-instruction slice of 0x1b7186194.
- The earlier assumption (nmt3325 viewer) of alphaPreFactor 81 / concentration 1 is superseded: real values 148.16 / 1.5.
- macOS IR (nmt3325) differs in splat_vertex; only the iOS metallib is used here.

## Current stopping point
C1-C3, C5 complete; C4 default established, ivar→function-constant link not traced.

## Work the next AI must not repeat
The SplatConstants fill path (C2-C6), the per-splat packing (C7), tile field offsets (C8), the fragment/resolve
equations (C9-C11) and the debug-default read (C12).

## Remaining scope and pending PR dependencies
No dependencies. Remaining: trace `_flyoverPbrSplatRendering` (+0x4d2) consumers to the `Flyover::usePbrRendering`
pipeline function constant; `colorAdjustmentEnabled` runtime state and hue/saturation/brightness values; the
`sortBucket`/`updateSplatsOrdersLate` octile ordering; the second SplatsInstance caller 0x1b756c5b0.

## Exact next action and its expected result
REA `xrefs` on the `_OBJC_IVAR_$_VKDebugSettings._flyoverPbrSplatRendering` ivar-offset symbol and on the selector
`flyoverPbrSplatRendering`, then decompile the pipeline-setup function that writes the splat function constants
(FlyoverSplatsShader pipeline creation); expected: the bool read from VKDebugSettings feeds `usePbrRendering`.

## Proposed state/documentation update
TASKS.md: add RE-004 row (included). STATE.md: add "Flyover splat render path (RE-004, pending review)" under existing research.
