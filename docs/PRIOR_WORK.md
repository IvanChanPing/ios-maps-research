# Preserved work: search before redoing

The [catalog](../artifacts/catalog.json) lists immutable release assets and hashes.
Each pack has a member inventory containing original relative paths, sizes and
SHA-256 values, plus explicit exclusions. Fetch with
`python3 scripts/research.py fetch PACK_NAME`.

| Pack | Restored content and purpose |
|---|---|
| research | `.research/project/`: prior docs, renderer/application source, REA results, original symbol/function/resource indexes, tile data, STYL decoder, Claude and Codex evidence |
| original-inputs | `.research/project/artifacts/`: retained extracted original binaries, dyld cache companions and resources |
| claude-scratch | `.research/scratch/claude/`: experiments, oracle results, decompiles, render/debug scripts and intermediate findings that had lived outside the main project |
| tools-linux-x64 | `.research/toolchain/`: versioned native tools and portable launch instructions |
| tools-current-linux-x64 | `.research/toolchain-current/`: the separate REA 6.10.1, Ghidra 12.2 and JDK 25 profile used by later saved evidence/checkpoints |
| oracle-python | `.research/oracle-python/`: preserved Unicorn Python distribution and native library for the existing function-oracle scripts |
| supplement | `.research/supplement/lane-resources/`: later extracted lane resources; also restores the source Cargo.lock under the original project path |
| comparisons | `.research/comparisons/`: previously evaluated external VMP4 decoder, older macOS decompiles, current-tile outputs, function comparison and additional project notes |

## Historical notes

After fetching research, use this complete historical-document catalog. Read the
selected task's required sources and relevant dependencies in full; each task
specifies its reading scope. Do not confuse access to the whole archive with a
requirement to read unrelated UI/build history for every function question:

1. `project/docs/IOSMAPS_ENGINE_LOCATIONS.md` — complete identities, scope,
   address conventions, resource inventory and limitations.
2. `project/docs/IOSMAPS_ENGINE_BUILD_INSTRUCTIONS.md` — staged original-code
   locations and dependency map. It is not proof those stages are implemented.
3. `project/docs/IOSMAPS_RENDERER_CONTRACTS.md` — recovered renderer contracts.
4. `project/docs/IOSMAPS_RENDERER_IOS_LOOK_PLAN_CLAUDE.md` — Claude's chronological
   STYL/roads/mesh/polyline/POI findings, corrections and unresolved questions.
5. `project/docs/IOSMAPS_REA_JOURNAL.md` — wider investigation history.
6. `project/docs/IOS26_SCREEN_SPEC.md` — UI-reference distinctions; do not conflate
   the UI recording with the binary version used for engine analysis.

All paths in this section are relative to `.research/`. Old absolute box paths
inside notes identify historical provenance, not a requirement to access that
machine. Translate them using these preserved relative paths. Never read a
contributor's unrelated home memory to compensate for an incomplete handoff.

## Where the existing decompiles and tools are

- `project/codex-review/evidence/` and `project/claude-review/evidence/`
- `project/codex-review/engine-stage123/{geoservices,vectorkit}/`
- `project/codex-review/styl-decoder-claude/mgcl-decompiles/`
- `project/rea/ci-app3/` and `project/rea/ci-ui/`
- `scratch/claude/` for additional `.c`, `.s`, oracle and comparison files
- `project/codex-review/engine-locations/complete-symbol-locations.jsonl` and
  `complete-function-locations.jsonl` for exact source navigation

Search these indexes and prior PRs by image, symbol, address and format name before
opening a new analysis. A missing name in one search is not proof no work exists.
The full member inventories make every archived file discoverable.

For the five POI anchors, [search_prior.py](../scripts/search_prior.py) preserves
the exact search scope, matching paths, hashes and observed record metadata.
Its output is a navigation index; it does not replace inspecting the evidence
behind a behavioral claim or checking the complete location indexes.

Also read [saved external comparisons](COMPARISONS.md) before repeating a decoder
search or treating an older-build decompile as current iOS authority.

Exclusions are recorded rather than hidden: reinstallable dependency caches,
live IPC/process state, local credentials, generated Android outputs and the
duplicate IPSW container. Retained extracted original inputs are preserved.
Credential-bearing live manifest captures are not distributed; their schema,
analysis and offline tile/style evidence are preserved. Report any required
missing research artifact as a packaging defect rather than silently recreating it.
