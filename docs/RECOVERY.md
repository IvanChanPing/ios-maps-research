# Recovery and explicit stopping points

Return to the last incomplete [README stage](../README.md) after resolving the
condition. Do not discard working evidence or retry a known failed route blindly.

| Observation | Required action |
|---|---|
| Private repo/release denied | Verify existing GitHub login and repo access; preserve exact status. Ask only for missing access, never credentials in chat. |
| Download interrupted | Keep the partial file separately; complete download and verify its full catalog hash before extraction. |
| Hash mismatch | Do not extract/use it. Compare asset identity, version and server response; preserve the mismatch receipt. |
| Unsupported OS/tool version | Read TOOLCHAIN; use a documented compatible profile. Do not invent flags or silently upgrade the reference toolchain. |
| Not enough RAM/storage | Choose a compatible smaller task or provision the stated requirement; never launch duplicate imports hoping one wins. |
| Analysis request timed out | Check retained session ownership and progress. A live import is not failed. Reconnect, then retrieve saved output. |
| Checkpoint cannot load | Preserve it and its version metadata. Use portable exports; investigate compatibility before any new import. |
| Task already claimed | Read its issue/PR and select an independent task or request explicit handover. |
| No ready tasks | Inspect dependencies and active PRs; contribute a bounded dependency finding instead of duplicating completed work. |
| Output is truncated | Retrieve all pages/continuations and reconcile counts. A summary is not the complete evidence. |
| Review cannot finish | Record INCOMPLETE, the examined scope and exact missing evidence. No approval by timeout. |
| Session ends | Save task state, raw outputs, tool/input identities and next exact action; leave a resumable draft. |

See [SETUP](SETUP.md), [WORKFLOW](WORKFLOW.md), [PRIOR_WORK](PRIOR_WORK.md) and
[REVIEWING](REVIEWING.md) for the owning procedures.
