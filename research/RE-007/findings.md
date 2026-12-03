# RE-007 — Findings recovered from other iOS Maps sessions

Updated: 2026-12-03 17:54 UTC

This publication preserves saved work. The table describes what the originating
sessions recorded, not a fresh independent proof of their native-behavior claims.
Raw evidence, failed operations, provider truncations and implementation checks
remain separate. No original application, device or native oracle was rerun here.

## Existing published findings

All-state GitHub enumeration returned four PRs: [#2 POI readers](https://github.com/IvanChanPing/ios-maps-research/pull/2),
[#3 splat shading](https://github.com/IvanChanPing/ios-maps-research/pull/3),
[#4 Flyover selection/LOD](https://github.com/IvanChanPing/ios-maps-research/pull/4),
and [#5 texture decode/upload](https://github.com/IvanChanPing/ios-maps-research/pull/5).
All were open at collection time; none is silently promoted to accepted evidence.
Their complete bodies and exact heads are retained in `pulls.json`, with discussion
snapshots alongside it. This packet supplements them instead of re-exporting them.

## Cross-session findings index

| Claim | Saved observation / result | Source and coverage | Remaining boundary |
|---|---|---|---|
| RE-007-C1 | Requester priority reaches request-key uint32 +0x60 and presence +0x64. Type 75 encoder and collector insertion were traced beyond a provider cutoff using original assembly. | [Request construction](summaries/tile-loading-backward-20261203--completion-audit.json), six requested outputs recovered; [earlier graph](summaries/tile-loading-backward-20261203--summary.json). | Prefetch virtual target, complete transitive selection dependencies and device download execution remain unresolved in the source report. |
| RE-007-C2 | Collector deduplicates request-key holders while appending tile/index relationships. | [Load-order result](summaries/flyover-load-order-20261203--result.json): 1,817 nodes, 2,276 edges; two requested outputs recovered. | This is insertion behavior, not proof of network dispatch order. Provider truncation and unresolved parameter bindings are retained. |
| RE-007-C3 | Road-width, polygon-data creation and mesh-building backward slices were saved. | [Roads/land report](summaries/roads-land-slices-20261203--report.json): 3/3 slices, exact evidence IDs and source hashes. | Polygon creation reaches the 3,000-operation provider cap and records 385 omitted edges. Intraprocedural def-use closure is not complete control/alias/callee coverage. |
| RE-007-C4 | Road direction samples a word-length road span. Direction changes have a signed ±0.01 deadband. PID343 controls mesh positioning; ordinary captured road families and elevated style families differ. | [Orientation findings](summaries/native-label-orientation-20261203--orientation-findings.json): 2,180 road styles, 52,320 zoom rows; 729 definitions switch mesh mode at integer zoom 12–14. | Style-family cutovers are not universal activation or pitch thresholds. Camera semantic input binding and runtime parity remain separate. |
| RE-007-C5 | Native PID9 and PID478 fallback bytes decode to float32 10.0. | [Font defaults](summaries/native-label-density-20261203--native-font-defaults.json), original addresses and byte strings retained. [Collector coverage](summaries/native-label-density-20261203--collector-full-coverage-report.json): 77/77 native responses, 64 real attribute rows, 3,072 zoom rows. | Fallback constants alone do not prove actual road size. The real fixture does not contain the requested 97th-road example. |
| RE-007-C6 | Type-75 bounds and geocentric helper output were collected. | [Bounds receipt](summaries/type75-gettilebound-20261203--result.json) and [geocentric receipt](summaries/type75-geocentric-20261203--result.json), each 2/2 outputs plus identity receipts. | Collection completeness is not semantic completeness. Raw outputs are in the release pack. |
| RE-007-C7 | POI work identifies three remaining fronts: normal class82 producer/query context; placement virtual slot +0x78/collision admission; icon variant/tint/screen anchor. | `verification/native-poi-plan-execution-20261203/evidence-frontier.json` in the pack, with referenced evidence included. | These are remaining questions, not a completed native POI implementation. |
| RE-007-C8 | Building/address session saved a provider recovery receipt. | [Recovery receipt](summaries/building-address-slices-20261203--recovery.json). | A successful open/recovery reply is not a building/address behavior result. No finding is invented to fill this session's incomplete work. |
| RE-007-C9 | Android host checks record word-span direction, readability, fades and occlusion work. | [Word span](summaries/native-label-word-span-20261203--final-report.json): 465 checks/227 real labels; [occlusion](summaries/native-label-occlusion-20261203--final-report.json): six host steps, 256 hidden and 104 visible probes; [readability](summaries/native-label-diagonal-fit-20261203--report.json). | These are prior implementation-test receipts. They do not prove original iOS equivalence or physical-phone UI acceptance. |

## Full preserved collections

The archive contains all selected text/research outputs from these 15 collections,
plus the recursively referenced retained REA JSON outputs:

- `building-address-slices-20261203`
- `flyover-load-order-20261203`
- `native-label-density-20261203`
- `native-label-diagonal-fit-20261203`
- `native-label-fade-20261203`
- `native-label-occlusion-20261203`
- `native-label-orientation-20261203`
- `native-label-pitch-20261203`
- `native-label-visibility-20261203`
- `native-label-word-span-20261203`
- `native-poi-plan-execution-20261203`
- `roads-land-slices-20261203`
- `tile-loading-backward-20261203`
- `type75-geocentric-20261203`
- `type75-gettilebound-20261203`

`manifest.json` maps every original source to its portable archive path, byte
count and SHA-256. Original absolute paths in raw JSON are provenance strings;
resolve them through this manifest after extraction. Raw bytes were not rewritten.
Repeated source identities were deduplicated; each archive path is unique.
The enumerated exclusions are compiled artifacts and runtime/lock files, not
silently discarded findings. This is a fixed saved-output snapshot, not a claim
that ongoing sessions can never produce newer findings.

## Retrieve and check

[Evidence release](https://github.com/IvanChanPing/ios-maps-research/releases/tag/session-evidence-20261203-1754)
contains `iosmaps-session-evidence-20261203.tar.gz` (97,895,049 bytes).

```sh
gh release download session-evidence-20261203-1754 \
  --repo IvanChanPing/ios-maps-research \
  --pattern iosmaps-session-evidence-20261203.tar.gz
sha256sum iosmaps-session-evidence-20261203.tar.gz
```

Expected SHA-256:
`a43f665c3e96e8ced6f818b39cdc612f1541ca4652948a5118fe2e22be556738`.
The author verified all 1,922 archive members against the manifest; zero selected
references were missing. Uncompressed evidence totals 2,092,394,135 bytes.
Extract only on a data volume with adequate space. Treat saved scripts as source
to review, not commands to execute merely because they occur in this archive.

## Independent review and next work

Review native claims against the original outputs and their exact binary identity.
Do not equate complete file collection with complete reverse engineering.
Keep PRs #2–#5 pending until their independent review; this packet neither closes
those tasks nor takes over their owners. No engine was opened, closed or reset.
