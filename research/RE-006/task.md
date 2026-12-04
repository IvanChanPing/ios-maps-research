# RE-006 — Flyover R3D texture decode and GPU upload path

Updated: 2026-12-02 UTC
Base commit: d32e77f86505195e6eac3c87179c66dbf350f95a
Target: 24B156 / iPhone17,1 VectorKit sha256 306f85474974832f7fcae2c2593cfc463c231f68ec8c204f7711096c3c8a1749
Tools: REA 6.10.1 + Ghidra 12.2 retained session (procedure_pseudo_code, read_bytes); dyld stub resolver (outputs/stub_resolver_res.py)
Status: in progress (draft)

## Objective and acceptance criteria
See [docs/tasks/RE-006.md](../../docs/tasks/RE-006.md).

## Findings
See [findings.md](findings.md) (RE-006-C1..C6).

## Prior work
RE-005 (tile selection) is separate; no prior PR covers texture decode.

## Exact next action
Resolve the CMPhoto option keys (read the 24B156 dyld cache GOT for 0x1e0133e50/0x1e0133e60 via the stub resolver) and find the callers of R3dResourceDecoder that set the two bools.
