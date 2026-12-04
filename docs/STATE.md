# Current research state

Reference: iPhone17,1 build 24B156. This import preserves earlier work; it does
not claim all earlier tests were repeated during publication.

## Established inventory

The prior engine index records 21 selected binaries, 427,954 function starts,
459,978 symbol-associated locations and 261 framework resources. These are
inventory counts, not counts of completed decompiles. The complete index and
its reconciliation report are in the research pack; see [Prior work](PRIOR_WORK.md).

## Existing research to reuse

- VMP4 envelope, chapter decompression and native XY decoding; retained exact
  fixtures cover 14,893 vertices. The bootstrap smoke check reproduces this unit.
- STYL chapter decoding, matching graph and road-style research.
- DaVinci street-surface extraction, tmesh and lane polyline decoders.
- Prior notes report tmesh/original-oracle agreement on 36 blobs and polyline
  agreement on three blobs. Preserve those receipts; distinguish a rerun from
  merely reading the old report.
- Source snapshots of the application and renderer, including Claude's work.

## Active frontier

The last renderer handoff's later entries move from roads/crosswalks into building
names and addresses. It identifies `_readPois`, `_readLabels`, `hp_readLabel`,
`_readPoisAddendum` and `decodeLocalizations`. Address labels are not established
by that note. Lane texture/pattern and some ordering/unit claims also remain
qualified. Read the full chronological handoff, not only its older top block.

## Accepted continuation map

[RE-001](../research/RE-001/findings.md) locates all five anchors for GeoServices
SHA-256 `c74f894bdaefaa2ce5fe8f25ed83c84ece02cc1b234842b96aa1052704f86373`.
It reuses the saved `hp_readLabel` pseudocode and compares its calls, branches,
field stores and 24-byte record stride against original instructions. The
`0x192f9748c` anchor is a nested `decodeLocalizations` callback, not the parent
decoder entry. This supersedes those specific shorthand/coverage statements in
the historical handoff; the original notes remain unchanged.

The contribution files preserve their authoring-time pending/evaluation wording.
Acceptance is recorded by the merged PR and this main-branch state, not by those
older local-status statements. Read the [task record](../research/RE-001/task.md),
[evidence](../research/RE-001/verification.json), and live PR review before reuse.

Start with [RE-002](tasks/RE-002.md), after checking live PRs. Recover the complete
current `_readPois` path and settle the helper's effective argument convention
before assigning fields to a real retained POI tile. Follow-on work is listed in
[TASKS.md](TASKS.md). Production renderer changes remain separately scoped work.
