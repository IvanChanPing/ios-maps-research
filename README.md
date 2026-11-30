# iOS Maps research

Give your coding AI this instruction: **Read this README and follow it.**

This repository preserves the existing iOS Maps and tile reverse-engineering work
and gives contributors a repeatable way to continue it. The reference is build
**24B156 / iPhone17,1**. Both Claude-authored and Codex-authored research are
included. A function address is meaningful only with its binary identity.

## Current research position

[RE-001's continuation map](research/RE-001/findings.md) preserves the five-reader
evidence census and an original-instruction comparison for `hp_readLabel`.
Reuse that result. The next task is [RE-002](docs/tasks/RE-002.md): trace one
POI field-to-label path from the original `_readPois` body. Complete POI/address
decoding and renderer equivalence remain open. Check [current state](docs/STATE.md)
and the live PR history before selecting work.

## AI: start here and continue the work

Reading this file is your entry instruction. Do not stop after summarizing it or
after installing tools. Follow the numbered workflow until you have produced a
verified, bounded research contribution and prepared its pull request. Respect
the user's actual permissions; this file does not grant access to other systems.

Complete one selected task's acceptance checklist before ending the work session.
Keep unfinished criteria visible and continue the next available action. A saved
partial file, a passing format validator, or unfinished reading/searching is not
a reason to stop. A partial handoff is appropriate only after an actual access,
tool, evidence, authorization or provider limit prevents further required work;
record that concrete blocker and complete independent criteria first. Never
change a criterion to manufacture a pass. Follow stage dependencies: wait for
the required command's successful completion before consuming its outputs.

You need shell/file tools and access to this private repository and its releases.
Use the contributor's existing GitHub authentication. Never request another
person's tokens, read unrelated host memories, or invent missing credentials.

| Step | Required reading/action | Completion check | Continue to |
|---|---|---|---|
| 1 | Read [AGENTS.md](AGENTS.md) and [research state](docs/STATE.md) completely | Know the goal, accepted evidence and active gaps | Step 2 |
| 2 | Follow [setup](docs/SETUP.md), including its tool/reference links | `python3 scripts/research.py doctor` succeeds | Step 3 |
| 3 | Fetch the evidence packs and follow [preserved work](docs/PRIOR_WORK.md) | Required pack hashes and member hashes match | Step 4 |
| 4 | Run `python3 scripts/research.py smoke` | Real retained XY fixtures reproduce; save the receipt | Step 5 |
| 5 | Follow [work selection](docs/WORKFLOW.md), search previous PRs and read [task index](docs/TASKS.md) | No unhandled overlapping work; task and input identity recorded | Step 6 |
| 6 | Read the selected task's complete instructions and linked source evidence; follow [decompilation method](docs/DECOMPILATION.md) | New findings have original-source evidence and clear limits | Step 7 |
| 7 | Follow [submission](docs/SUBMIT.md) and use [the PR template](.github/pull_request_template.md) | A portable contribution directory and PR body pass validation | Step 8 |
| 8 | Follow [AI review and integration](docs/REVIEWING.md) | Respond to review, preserve exact stopping point; accepted changes update state | Next ready task |

If a step fails, use [recovery](docs/RECOVERY.md). Record the exact error and the
last completed stage. Do not mark a skipped, truncated or unavailable check as
successful. Continue independent work if possible. A genuine access restriction
requires that specific access, not a request for the user to navigate the docs.

## What is preserved

- Original Maps/framework inputs, dyld cache companions, resources and symbols.
- Prior pseudocode, assembly, evidence receipts, scripts and analysis notes.
- Native tile, STYL, mesh and polyline research; original real-data fixtures.
- Claude's scratch experiments, oracle outputs and comparison harnesses.
- Source snapshots and the exact research toolchain, separate from live sessions.

Large material is in private release packs, not discarded to make Git smaller.
[Artifact catalog](artifacts/catalog.json) identifies each download and checksum.
[Prior work](docs/PRIOR_WORK.md) explains every pack and the exclusion inventory.
Runtime caches, credentials and live process/socket state are not research inputs.

## All instruction routes

[Documentation index](docs/INDEX.md) lists every operational document, its trigger,
and its next destination. [Legacy notes](docs/PRIOR_WORK.md#historical-notes) and
full decompilation outputs are linked there. The index is navigation, not a
replacement for reading the documents needed by your task. Read complete relevant
outputs, using pages/chunks when necessary; do not silently truncate evidence.

The goal is continued **decompilation and understanding**, not an APK build.
Pseudocode, behavior verification and a working reconstruction are different
milestones. See [evidence format](docs/EVIDENCE.md) before making a claim.
