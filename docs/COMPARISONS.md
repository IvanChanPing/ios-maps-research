# Saved external decoder evaluations and additional notes

Fetch `comparisons` using [SETUP](SETUP.md). All paths below are relative to
`.research/comparisons/`. The member inventory supplies exact file hashes.

- `vmp4-dump/src/` preserves the evaluated source checkout from
  [19h/vmp4-dump](https://github.com/19h/vmp4-dump), commit
  `7743d2817203c11c958daeca2248e84fcd2b32b6`, including Cargo.lock and its license
  in `readme.md`. `disasm/23B5067a/` contains the upstream older-build decompiles.
- `vmp4-dump/bin/vmp4-dump` is the already-built Linux evaluation executable.
  `tiles/` and `claude-tiles/` contain the actual retained inputs and outputs.
- `vmp4-original-source/` preserves the separate source tree used by the saved
  comparison script. Do not silently collapse distinct source snapshots.
- `vmp4cmp/cmp.py`, `cmp.out`, and `cmp.err` preserve the earlier function/callee
  comparison. The script's old absolute paths are provenance: translate its
  source to `vmp4-original-source/`, symbols to `scratch/claude/gs-syms.txt`,
  and cache to the `original-inputs` pack before any justified rerun.
- `notes/reference_vmp4_dump_vs_iosmaps_renderer_2026_11_30.md` records evaluated
  decoder coverage, failures on newer tiles, source comparisons and remaining
  forensics references. Follow its exact output paths before repeating work.
- `notes/reference_vectorkit_symbols_dump_2026_11_30.md` records symbol lookup,
  oracle details, corrected color order and extraction/storage gotchas.
- `notes/project_iosmaps_ios26_by_hand_2026_11_29.md` preserves the chronology of
  UI/source distinctions, textures, tile styles and early STYL work.

These notes are dated historical claims with superseding entries. For example,
the early project note's ARGB interpretation is superseded by the later symbol
note's byte-order correction. Do not promote an old note just because it appears
first. This package preserves the existing investigation; publishing it is not
a rerun of each reported test.

The external project's README identifies macOS14.1 build23B5067a as its source.
Our original iOS reference is24B156. Use those older decompiles as navigation and
comparison evidence; verify each applicable function against the exact current
image before accepting its behavior. A matching name or container version does
not establish identical format semantics. Preserve failed decoder outputs so the
next AI does not repeat the same investigation without new evidence.

Continue to [PRIOR_WORK](PRIOR_WORK.md), [TASKS](TASKS.md), and
[EVIDENCE](EVIDENCE.md).
