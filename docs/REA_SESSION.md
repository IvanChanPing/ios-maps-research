# Start or reconnect to retained REA analysis

Read [TOOLCHAIN](TOOLCHAIN.md), [DECOMPILATION](DECOMPILATION.md) and
[RECOVERY](RECOVERY.md). Before launching, inspect your task's session record.
Reuse a live session for the same input hash. A portable export restores saved
observations, not a running Ghidra process.

After fetching tools, read the bundled runtime's `README.md` and packaged skill
under `.research/toolchain/runtime/node_modules/rea-agents/skills/`. Their linked
references explain provider setup, evidence paging and recovery. Check the actual
advertised schema: newer upstream documentation can name unavailable tools.
Upstream contributor policies apply to contributions to that upstream project;
this repository's contributions use [AI review](REVIEWING.md).

Use a persistent terminal or process supervisor whose input owner stays alive:

```sh
.research/toolchain/node/bin/node scripts/rea-session.mjs
```

Do not pipe a finite heredoc into it. The process prints a ready record with tool
schemas, then accepts one JSON request per line. Use those actual schemas to
construct requests. Each request adds an `output` field naming a new evidence
file, using lowercase letters, digits, underscores and hyphens only:

```json
{"name":"binary_session","arguments":{},"output":"session-before-work"}
```

The default session directory is `.work/rea/`; an absolute first command argument
selects a separate task-owned directory. Responses are saved exclusively under
its `evidence/`, with byte counts and SHA-256 receipts. Existing evidence filenames
are never overwritten. `cache`, `config`, `data`, `state` and `tmp` stay with that
session. Record process/terminal identity, input channel, binary hash, versions,
evidence paths and how the next session can reconnect in `research/TASK-ID/task.md`.

The launcher selects the bundled JDK/Ghidra without altering global configuration.
It preserves the previous research's 1536M Ghidra heap; check available memory
before importing a large image. Do not launch a second import after a timeout.
If your checkout has a long path, set `TMPDIR` to a short task-owned writable
directory before launch. The driver rejects paths longer than 70 bytes so the
provider can add its socket filename within the platform's Unix-socket limit.

Open an original image only after checking identity and prior exports. Use
`open_binary` with the discovered schema, then focused original-function queries.
Page retained evidence and export a bundle as directed by the runtime's skill.
Record incomplete exports or unavailable referenced evidence explicitly.

Keep the process and input channel alive when a question or AI turn finishes.
Do not send EOF, `close_binary`, reset, or `{"close":true}` as routine cleanup.
An explicit owner-requested shutdown is separate from contributing a finding.

Next: [EVIDENCE](EVIDENCE.md), then [SUBMIT](SUBMIT.md).
