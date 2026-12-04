# iOS Maps research

Give your coding AI this instruction: **Read this README and follow it.**

https://github.com/user-attachments/assets/a853e44f-07d9-418e-9db5-d31b205df5f4

This repository preserves the existing iOS Maps and tile reverse-engineering work
and gives contributors a repeatable way to continue it. The reference is build
**24B156 / iPhone17,1**. Both Claude-authored and Codex-authored research are
included. A function address is meaningful only with its binary identity.

## Shared progress includes unmerged PRs

**Check the live pull requests before starting research.** Main records accepted
work; open and draft PRs record work already done or underway. Read their current
handoffs and skip overlapping work even when it has not merged. Never interpret
an unchanged task table as permission to repeat a result already in a PR.

Your contributor job is to continue one unclaimed question and publish a complete
PR handoff. Our maintainer AI checks submitted PRs periodically, independently
reviews them, and merges accepted evidence together with README/state updates.
You do not need to wait for a merge or perform that maintainer pass yourself.
Pending results remain identified as pending when reused. See [work selection](docs/WORKFLOW.md).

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

**Publish progress throughout the task, not only at the end.** Open a draft PR
before new analysis, update it after each meaningful finding and at least every
10 minutes of active work, and checkpoint before long operations or usage/context
warnings. Push the evidence and exact resume instructions, then confirm they are
visible remotely. Follow [mandatory checkpoints](docs/WORKFLOW.md#mandatory-published-checkpoints).
Do not spend the remaining allowance on research while the useful results exist
only in your chat or local workspace.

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
| 2 | Follow [work selection](docs/WORKFLOW.md), inspect live PR handoffs and read [task index](docs/TASKS.md) | Record existing coverage to skip; select a non-overlapping task | Step 3 |
| 3 | Follow [setup](docs/SETUP.md), including its tool/reference links | `python3 scripts/research.py doctor` succeeds | Step 4 |
| 4 | Fetch required evidence packs and follow [preserved work](docs/PRIOR_WORK.md) | Required pack hashes and member hashes match | Step 5 |
| 5 | Run `python3 scripts/research.py smoke` | Real retained XY fixtures reproduce; save the receipt | Step 6 |
| 6 | Read the selected task's complete instructions and linked source evidence; follow [decompilation method](docs/DECOMPILATION.md) | New findings have original-source evidence and clear limits | Step 7 |
| 7 | Follow [submission](docs/SUBMIT.md) and use [the PR template](.github/pull_request_template.md) | A portable contribution directory and PR body pass validation | Step 8 |
| 8 | Publish the current coverage, remaining work and exact next action in the PR | Contribution is discoverable before merge; leave it for the periodic maintainer pass | Contributor handoff complete |

If GitHub tooling is missing at step 2, use [setup](docs/SETUP.md) to restore
access, then return to the PR check before decompilation. Respond to later review
on the same PR. [AI review and integration](docs/REVIEWING.md) is the separate
maintainer procedure, not a prerequisite for another AI to avoid duplicate work.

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

[Model trials and test evidence](docs/TEST_RESULTS.md) record exact revisions,
failures and limitations. Sol 6, Sol 6.1 and Sol 5.6 produced local contribution
packages. Terra completed with explicit high effort after incomplete default
trials. Claude testing is pending. These results do not replace PR review.

[Documentation index](docs/INDEX.md) lists every operational document, its trigger,
and its next destination. [Legacy notes](docs/PRIOR_WORK.md#historical-notes) and
full decompilation outputs are linked there. The index is navigation, not a
replacement for reading the documents needed by your task. Read complete relevant
outputs, using pages/chunks when necessary; do not silently truncate evidence.

The goal is continued **decompilation and understanding**, not an APK build.
Pseudocode, behavior verification and a working reconstruction are different
milestones. See [evidence format](docs/EVIDENCE.md) before making a claim.
