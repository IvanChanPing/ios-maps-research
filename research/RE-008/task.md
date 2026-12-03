# RE-008 — Building-number / address label data source

Updated: 2026-12-03 UTC
Base commit: 264ebb7b7b431100c278a79387088771eec26a99
Target: 24B156 / iPhone17,1 (STYL native-default-58552.styl sha256 bf7ac8fa…5daa44; VectorKit sha256 306f8547…1a749 for identity)
Tools: styl-decoder match tree walk (outputs/styl_buildingnumber_paths.py), compile_styles.resolve (outputs/visibility.py), live tile probes (outputs/probe_tiles.py, outputs/probe_cities.py)
Status: complete for the bounded question

## Objective and acceptance criteria
See [docs/tasks/RE-008.md](../../docs/tasks/RE-008.md).

## Findings
See [findings.md](findings.md).

## Prior work
PR #6 (RE-007) preserves Codex's building-address summaries: it searched only US tiles (style 56/68/67/11/13 at z14–17) and only point type 190, and found none. This task corrects the search key (190 OR 191) and the region.

## Exact next action
App side (iosmaps-native-test): Japanese addresses need no new download — admit tileset-1 point types 181/182/189 in tile_wire.cpp place_labels (+ the two Java cache type whitelists) and style them with SubMuni-Oaza/Chome/Block appearance. Type 191 building names would need tilesets 13/68 at z17, which the app does not fetch. No vector source exists for US/EU house numbers in the samples.
