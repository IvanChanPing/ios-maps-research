# RE-001 — POI label continuation map

Recorded 2026-11-30 18:35 UTC. Pending contribution; independent review required.

## Identity and procedure

**RE-001-C1 (observed).** Reference iPhone17,1 / 24B156, image
`/System/Library/PrivateFrameworks/GeoServices.framework/GeoServices`, UUID
`277B0F69-F812-34EC-BBE7-E73C8B714413`, extracted input
`.research/project/codex-review/engine-stage123/targets/GeoServices`, SHA-256
`c74f894bdaefaa2ce5fe8f25ed83c84ece02cc1b234842b96aa1052704f86373`.
`raw/image-info.txt` identifies AARCH64 / ARM64e; REA calls the architecture
`arm64`. This is the extracted image, with retained unslid text addresses; no
rebasing, stub repair, binary edits, Apple application launch or live Apple service
access was performed. `__TEXT.__text` spans `[0x190406300,0x192fd9be4)`.

The research pack is SHA-256
`d6abb96fec6dd7cc6b290d4fd648a49ab0662cca0a28e602b2e4a860f353331c`.
`raw/pack-receipts.json` records all five required pack identities and successful
member counts: research 134812/134812, scratch 313/313, supplement 48/48,
comparisons 373/373, tools 18207/18207; zero missing in each. These receipts are
explicit transcriptions of fetch output, not newly fabricated tool output.
The catalog pins transport archives and inventories; `sources.json` identifies
reused individual files. Restore with `python3 scripts/research.py fetch PACK`.

`collect.py` replays ipsw 3.1.682 build
`f3293e75cfa2b6b1eef8cd1fb1bf68f864c49149`, image inspection and bounded
assembly. `raw/replay-commands.json` records actual commands and exit statuses.
Raw saved decompiler output and new raw assembly are separate from this analysis.
No new REA session was needed or started; no checkpoint was migrated or closed.

## Existing evidence, with coverage

**RE-001-C2 (observed inventory; absence limited to the declared search).**
`raw/complete-symbol-locations.jsonl` and
`raw/complete-function-locations.jsonl` contain all five task anchors plus the
varuint callee. All six are within the GeoServices owner and present as function
starts. `raw/anchor-ranges.json` gives distances to the next start; these are
navigation spans, not independently proved semantic body sizes.

| Anchor, unslid entry | Next start / span | Existing current-build evidence | Remaining boundary |
|---|---|---|---|
| `_readPois` `0x1905c95f4` | `0x1905cabb0` / 5564 B | Symbol and entry-caller pseudocode; scratch `readPois.s` is **0 bytes**, `readPois.err` is 14232 bytes of warnings. Saved comparison reports 35 named callees, including `hp_readLabel`. | No nonempty current-build owning body found. Decode POI field ordering and the actual helper call arguments. |
| `_readLabels` `0x192f9a70c` | `0x192f9bcfc` / 5616 B | `native-feature-label-owners.json`, evidence `ev_74534ccc206a957fa8426ed9007c13f70fc7287bb0a091449cce176e6ee43e7a`, locates it; entry-caller pseudocode and 23-callee saved comparison exist. | No current owning body found. Recover initialization of tile fields `+0x360`, `+0x380/+0x388`, `+0x420/+0x428` used below. |
| `hp_readLabel` `0x1905ac334` | `0x1905ac4ec` / 440 B | Nonempty 2247-character pseudocode in `native-feature-label-record.json`, evidence `ev_842547768b0db5a46988e7a55bdc25c25f97f0a5ada1830c4ffe1d7a6a2c3821`; scratch C copy is identical to normalized_result. | Fields/calls corroborated below; callers, effective arguments and second per-label varuint meaning remain unresolved. |
| `_readPoisAddendum` `0x192f9bcfc` | `0x192f9ccd0` / 4052 B | Symbol, entry-caller pseudocode; saved comparison reports 13 named callees. | No current owning body found. Recover only after base POI linkage is settled. |
| `decodeLocalizations…::$_0::__invoke` `0x192f9748c` | `0x192f974b8` / 44 B | Full demangled symbol identifies a callback taking two `void const*`; entry pseudocode references it as a function pointer. | This anchor is **not the main decodeLocalizations body**. Locate the actual decode path/callsite before requesting a parser body. Callback behavior has not been recovered here. |

Search scope: restored project, scratch and comparisons, all `.json`, `.c`, `.s`
and `.md` files using five names and addresses (23 matching files listed in
`raw/anchor-search-files.txt`); original symbol/function indexes separately.
A final unrestricted text search with the same pattern found 30 files, including
the symbol/TSV indexes and comparison `.out`; the seven additional files contain
no additional current owning pseudocode (`raw/anchor-search-all-files.txt`).
`raw/prior-pseudocode-index.json` finds three copies of the same hp evidence
record in the GeoServices evidence/snapshot/bundle, **one unique body**, not three
independent results. There are five expected task anchors: five located, one
current owning pseudocode body found, four missing in this search, one newly
assembly-compared. No function is declared nonexistent from this absence.

The entry evidence is
`native-vmp4-entry.json`, `ev_f8a03fcad4d479faa6c1f9b9c5129877670a6e41356a2bfc7fd70c9094a8a588`,
procedure `0x1905f4a7c`; its conditional expression calls `_readLabels`, `_readPois`
and `_readPoisAddendum`. This is caller evidence, not their implementations.
`native-polygon-features.json` also calls hp; hp is not established as POI-only.
No full behavior claim is made from those partially examined caller bodies.

The comparisons pack has older macOS **23B5067a** bodies for the first four
anchors in both `vmp4-dump/src/disasm/23B5067a/` and
`vmp4-original-source/disasm/23B5067a/`. The saved `vmp4cmp/cmp.out` compares names
and named direct callees, not implementations; its script estimates sizes from
symbol neighbors and omits unknown/stub callees from named sets. The old hp
body uses feature offsets `+0x20/+0x18` and tile offsets `+0x418/+0x420/+0x358`,
which must not replace the current offsets below. Neither older source tree is
silently substituted for the other. External decoder results and failures were
read from the preserved notes; they were not rerun or used as iOS authority.

The full chronological Claude renderer handoff ends at building names/addresses,
after reporting source/oracle progress on street surfaces and lanes. Its late
ITEM 2 block says all five readers are “Not decompiled yet.” That blanket claim
is superseded **only for hp** by the exact existing evidence above and the new
byte inspection below. Preserve the historical handoff unchanged. Its sampled
absence of address strings is not proof that address labels cannot exist.
The earlier journal/UI screenshot specification describes different UI authority;
no screenshot or Android result validates this native reader.

GitHub checks on 2026-11-30: `raw/pr-list.json` returns zero across all states,
including drafts; no list limit was hit. Task issue search and eleven separate
name/image/address PR searches also return zero (`raw/pr-search.json`). There
were therefore no matching PR bodies, diffs or review discussions to retrieve.
The initial combined OR query failed GitHub's five-operator limit; individual
queries corrected it. No claim/issue/PR was written because evaluation mode is
explicitly read-only.

## Original instructions versus the saved hp body

**RE-001-C3 (observed comparison).** Command:

```sh
.research/toolchain/bin/ipsw --no-color macho disass .research/project/codex-review/engine-stage123/targets/GeoServices --vaddr 0x1905ac334 --count 110 --quiet
```

`raw/hp_readLabel.s` contains 110/110 instruction words for the 440-byte
function-start span, including two zero-word UDF padding instructions at
`0x1905ac4e4` and `0x1905ac4e8`. All 108 preceding instructions were examined,
including the late success branch at `0x1905ac4d0`. The saved same-input
pseudocode in `raw/saved-hp_readLabel.c` was read completely and associated with
the original REA receipt, copied unchanged in `raw/native-feature-label-record.json`.
This is instruction-to-pseudocode agreement on the following observations,
**not byte equality between assembly and C**, nor full runtime equivalence.

| Instructions | Saved pseudocode observation corroborated |
|---|---|
| `0x1905ac368`, `0x1905ac378–0x1905ac38c` | Save initial cursor from `[x2]`; call `chapterReadVarUint32` at `0x1905c10dc`; test return bit 0; store low count byte at feature `+0x49` and low cursor word at `+0x38`. |
| `0x1905ac3dc`, `0x1905ac3ec` | Two further varuint calls per loop, each followed by zero-result failure branch. |
| `0x1905ac3f4–0x1905ac410` | First decoded uint must be strictly below saved incoming `x3`; cursor must be unsigned-below `[*incoming_x4 + 0x428]`. Failure branches join the diagnostic/return-zero path. |
| `0x1905ac414–0x1905ac424` | Store tile `+0x360` base plus first uint into tile `+0x420` record base at cursor stride `3*8 = 24` bytes. |
| `0x1905ac428–0x1905ac44c`, `0x1905ac3a4–0x1905ac3c4` | Search-like external call receives fields `+0x380/+0x388`, element size `0x18` and callback address `0x1905f1a98`; returned object's `+0x10` or zero is stored at output record `+8`; cursor increments by one. The external target is not named from an unresolved stub. |
| `0x1905ac4d0–0x1905ac4e0`, `0x1905ac394–0x1905ac3a0` | After loop, reload feature's byte count; if zero store null at feature `+0x10`, otherwise load first record using initial cursor and store that pointer; return 1. |

**RE-001-C4a (observed).** The helper consumes a count and two varuint reads
per label, but the second per-label result is only written to stack `+0x1c`
in this body; no subsequent instruction reads that slot. Its success/failure
still matters. This does not establish the second value's format-wide meaning
or whether another reader/version uses it. The loop decrements the full 32-bit
count while the feature count is stored/retested as a byte. No input constraint
ensuring count <=255 is established here; do not infer a bug or silently widen
the feature field in a reconstruction.

**RE-001-C4b (observed register use; unresolved signature).** Incoming `x0`
is retained as feature, `x1` as chapter, `x2` as cursor pointer, `x3` as numeric
bound, `x4` as pointer to a tile pointer. The body never uses incoming `x5`.
The saved decompiler displays a six-parameter signature with a `char* param_4`,
`ulong param_5` and unused `shared_ptr* param_6`, yet compares param_4 as a bound
and dereferences param_5. The mangled name also describes six source parameters.
Record this discrepancy; settle the effective call convention at a current
caller before assigning argument names/types or copying that prototype.
Optimized argument removal is a possible explanation, not proven here.

**RE-001-C4c (derived).** These instructions supply a concrete feature-to-output
record boundary: feature starting index/count and a first pointer, with 24-byte
records linking a table base plus offset and a lookup-derived pointer. They do
not establish POI coordinates, the full record's final eight bytes, localization
selection policy, label placement, feature IDs, addresses, or rendering.

## Ordered continuation (RE-001-C5)

1. **Next bounded question:** at `_readPois` `0x1905c95f4`, what exact values
   reach `x0..x5` at the `hp_readLabel` call, and which feature fields carry its
   result? Input must be the GeoServices hash/UUID above. Recheck ownership and
   the live PR/task state. Reuse the saved hp body, caller evidence and
   comparison as navigation. The current owning `_readPois` listing is missing;
   that is the explicit reason a new export is justified. Run:

   ```sh
   .research/toolchain/bin/ipsw --no-color macho disass .research/project/codex-review/engine-stage123/targets/GeoServices --vaddr 0x1905c95f4 --count 1391 --quiet
   ```

   Expected: 5564 bytes to next start `0x1905cabb0`, including a direct helper
   call (reported by saved comparison, still requiring inspection). Read the
   complete owning body and backward-slice each call's argument definitions,
   including alternate predecessors. Validate actual call destination against
   `0x1905ac334`, bounds/cursor sources against the helper register observations,
   and store widths against original instructions. Preserve missing branches or
   absence of the expected call as contradictions. A decompile request, if
   needed, is `procedure_pseudo_code` for that same address after checking the
   actual retained REA schema and session ownership under `docs/REA_SESSION.md`;
   no new full import merely because a query times out.
2. Then recover `_readLabels` at `0x192f9a70c` (1404 instructions / 5616-byte
   start span) to trace producers of `+0x360`, `+0x380/+0x388`, `+0x420/+0x428`.
   Validate header/version, allocation sizes and failure paths, not just offsets.
   Use older 23B5067a output only to navigate. This must precede claiming complete
   table or localization semantics.
3. Only after field linkage is established, compare one offline retained POI tile:
   `.research/scratch/claude/fetchlab/s13z16.bin` (identity in
   `raw/identities.json`). Enumerate its real chapters/versions with existing
   envelope tools, preserve raw payloads, and account for every consumed byte,
   label offset, capacity and coordinate index. Success means bounded offsets,
   exact declared counts and a traced feature-to-string relationship, not finding
   readable strings. No live refetch or Apple app launch is needed.
4. Follow `_readPoisAddendum` if the chosen tile's chapters/call path require it.
   Resolve `decodeLocalizations`' actual owner from caller code; do not use the
   44-byte callback as its parser. Address labels remain a separate open source
   question until original evidence establishes them.

## Verification and stopping point

Host smoke reproduces **14893/14893 vertices and 963/963 shape ranges**, zero
missing within retained fixtures (`raw/smoke.txt`). This verifies the XY bootstrap
only; no POI decode or original-code oracle was run. Pack counts and image
identity checks pass. C1–C5 have supplied evidence; validation is schema/path
checking and requires independent substantive review before acceptance.

Failed routes retained: empty historical readPois export and warnings; overly
broad initial search output was truncated, so the search was repeated as a
complete 23-path file list; initial JSON index filter used nonexistent
`container` instead of `owner` and returned zero, corrected to six records
without treating absence as evidence; initial smoke ran during extraction and
failed compilation, retained as `raw/smoke-premature.txt`, then passed after
restoration. No failed result was labeled a pass.

Stop after the continuation map and hp instruction check. No POI implementation,
APK build, retained oracle rerun, independent review, live PR or merge is claimed.
