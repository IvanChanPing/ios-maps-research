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
App side: admit point type 191 (as well as 190) to the existing BuildingNumber label path in iosmaps-native-test; no new data source is needed for Japan, and none exists in sampled US/EU tiles.
