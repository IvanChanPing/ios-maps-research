# RE-001 — exact POI reader continuation boundary

Updated: 2026-11-30 18:36 UTC
Base commit: cd7c519ea1399af667a4e25a8771e2a8db8e4bf3
Current branch: research/RE-001 (submitted research commit is recorded in local pr-body.md)
Target: iPhone17,1 / 24B156; GeoServices; UUID 277B0F69-F812-34EC-BBE7-E73C8B714413;
SHA-256 c74f894bdaefaa2ce5fe8f25ed83c84ece02cc1b234842b96aa1052704f86373.
Architecture: ipsw AARCH64 / ARM64e; saved REA arm64.
Tool: ipsw 3.1.682 f3293e75cfa2b6b1eef8cd1fb1bf68f864c49149; saved REA 6.10.1/Ghidra 12.2 output reused without a fresh import.
Issue / PR: none — IOSMAPS_EVALUATION_READONLY=1 explicitly prohibits external claims and writes.

## Objective and acceptance criteria

One bounded question: which exact reader/field boundary justifies further POI
analysis after reusing the retained work? C1 exact target/pack identity; C2 all
five anchors and prior PR/evidence search; C3 original assembly compared with
same-input nonempty saved body; C4 precise original-source observation with
limits; C5 executable ordered continuation. Evidence mapping is in verification.json.

## Prior work searched and reused

Read README, AGENTS, STATE, INDEX, SETUP, TOOLCHAIN, PRIOR_WORK, COMPARISONS,
WORKFLOW, TASKS, complete RE-001, DECOMPILATION, EVIDENCE, SUBMIT, REVIEWING,
RECOVERY, EVALUATION and REA_SESSION; contribution/verification/PR templates.
Read the six historical documents required by PRIOR_WORK, including all late
Claude handoff entries and chronological corrections. Used original symbol and
function indexes and the prior hp body rather than creating a duplicate analysis.

2026-11-30 GitHub query: `gh pr list --repo IvanChanPing/ios-maps-research --state all --limit 1000 --json number,title,state,isDraft,url`.
Expected coverage all open/draft/merged/closed; observed 0, no truncation.
`gh search issues RE-001 --repo IvanChanPing/ios-maps-research --include-prs --limit 1000 --json number,title,state,url` returned 0.
Separate `gh search prs TERM --repo IvanChanPing/ios-maps-research --limit 1000 --json number,title,state,url`
for hp_readLabel, _readPois, _readLabels, _readPoisAddendum, decodeLocalizations,
GeoServices and all five addresses returned 0 each. No matching body/review to
read, no overlapping claim found. Raw receipts saved. Initial 10-OR query was
rejected (more than five operators); this was a query error, not denied access.

## Original evidence and new findings

See findings.md, claims RE-001-C1 through RE-001-C5 and raw source receipts.
Five anchors located; one unique current owning body found and compared;
three main reader bodies missing in searched saved output; remaining localization
anchor is a callback. New exact-image assembly check supports 24-byte label
records and feature offsets +0x49/+0x38/+0x10, while identifying effective
argument ambiguity and the unread second varuint result. No full POI schema.

## Verification: commands, inputs, expected and actual results

All required packs restored with full archive/member verification; counts and
hashes in raw/pack-receipts.json. `python3 research/RE-001/collect.py` captures
seven successful commands plus eight file identities. Smoke: 14893 vertices,
963 ranges match retained real data. hp span: 110/110 words, including two padding
words. Saved hp C equals the REA normalized_result byte-for-byte (comparison
recorded separately from the assembly-to-pseudocode observations).
Run `python3 scripts/research.py validate research/RE-001` for format/path checks.
No independent substantive review has occurred.

## Failed approaches, contradictions and limitations

Preserved empty historical readPois.s and its warnings. Premature smoke failed
while research extraction was incomplete; successful rerun followed restoration.
Initial broad evidence output truncated; repeated as a complete path inventory.
Index lookup initially used container instead of owner; corrected rather than
inferring missing functions. Six-formal decompiler signature does not faithfully
express observed x0..x4 use; source-argument optimization remains unproven.
No address-label source, decoder implementation, POI fixture comparison, original
runtime oracle, APK, independent review or external PR/merge is claimed.

## Current stopping point

README stages 1–6 completed for this bounded map. Stage 7 is local package-only
under EVALUATION; stage 8 independent review/integration is pending. Findings and
criterion receipts are durable in this directory. Prior checkpoints untouched;
no live REA session started/reconnected, no process was reset or closed.
Authoring session: Codex /root in this evaluation; not an independent reviewer.

## Exact next action and its expected result

After independent acceptance, follow findings.md's ordered continuation. First
inspect `_readPois` 0x1905c95f4 on this exact hash with ipsw count 1391; find the
hp call and trace incoming registers/feature fields through all predecessors.
Expected span 5564 bytes to 0x1905cabb0. Compare with hp observations; preserve
contradictions. Then _readLabels producers, then one retained s13z16 tile whose
hash is recorded. Deeper REA work requires current session ownership/schema and
compatible checkpoint profile checks, not an assumed fresh import.

## Proposed state/documentation update

See proposed-state.md. Pending findings remain here; accepted STATE/TASKS/README
were not changed or marked complete. Submission/review cannot be claimed in
this externally read-only environment.

Final packaging correction: validation initially referenced its own redirected
output, which was truncated before the checker read it. The reproduced failure
is preserved in raw/validation-self-reference.txt; removed that circular command
receipt and captured the final successful validation after process completion.
Raw tool/decompiler outputs retain their original whitespace, so unrestricted
Git whitespace checking reports those raw lines (receipt retained). Authored
annotations and scripts are checked separately; original evidence was not cleaned.

Local commit initially failed because this fresh environment has no Git author
identity. Retained the staged contribution and used explicit per-command agent
identity `Codex <codex@localhost>` for the local research commit; no user's
identity or global Git configuration was invented or changed.
