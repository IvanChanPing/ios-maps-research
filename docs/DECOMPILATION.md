# Original-code investigation method

Read [PRIOR_WORK](PRIOR_WORK.md) and [TOOLCHAIN](TOOLCHAIN.md) first. Use existing
exports before new analysis. Native target identity is the original SHA-256,
image UUID/path and unslid address; a display name alone is insufficient.

1. Locate the exact original entry and verify that its address lies in its owner.
   Distinguish imports/shared addresses from the image's own implementation.
2. Read the complete owning body plus the callers, callees and referenced data
   needed to answer the bounded task. Preserve original pseudocode and assembly.
3. Record modes, conditions, input/output fields, widths, ordering, constants,
   and error paths. Label observation, derivation and hypothesis separately.
4. Compare recovered behavior against real retained inputs or an original-code
   oracle when applicable. A source port passing a test proves only that coverage.
5. Save negative results and disagreements. Correct stale findings with a new
   evidence record and a supersedes link; never erase the earlier record.

Use a retained REA MCP session for deeper queries. The upstream installed skill
and tool schema are authoritative for invocation. Keep a session record with
artifact hash, provider versions, workspace, input channel and evidence output.
Never send close/reset or terminate a healthy loaded engine at task completion.
Static `ipsw` inspection is appropriate for original bytes/symbols/assembly; it
does not by itself establish high-level behavior or runtime rendering.

Create findings using [EVIDENCE](EVIDENCE.md), then [SUBMIT](SUBMIT.md).
