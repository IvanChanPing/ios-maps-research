# Toolchain and invocation authority

The supplied profile is Linux x86-64. Tool receipts in the release catalog pin
the exact binaries and packages; do not replace them with `latest`.

- `ipsw` 3.1.682: original Mach-O/shared-cache identities, symbol lookup and
  bounded disassembly. Run `.research/toolchain/bin/ipsw macho --help`, then the
  selected subcommand's `--help` before invoking it.
- REA 6.5.0 and MCP client 2.3.1: the existing research's retained-analysis route.
  Node must satisfy `^22.19.0 || ^24.11.0 || >=26.0.0` for this REA package.
- Ghidra 12.1.4 with a compatible JDK: the recorded working native-analysis route.
  Read the packaged REA README/skill and inspect its current tool schemas before
  requests. An extracted image differs from an image still in its original cache;
  record rebasing/stub treatment explicitly.
- C++17 compiler: host decoder comparisons only; no APK build is required.

Some historical launch scripts contain absolute author-machine paths. They are
preserved as provenance, not runnable setup instructions. Use the supplied
portable launcher and paths reported by `research.py doctor`. Never execute old
watchdogs or scripts that kill sessions on a contributor's machine.

Follow [retained REA sessions](REA_SESSION.md) for the exact portable command,
input format, evidence output and reconnection procedure. Node 24.22.3 and
Temurin JDK 21.0.13.1+2 are bundled; the catalog pins their actual files.
The JSON streaming helper is preserved from REA 6.10.1 separately from the
REA 6.5.0 analysis runtime; its license is in `scripts/vendor/REA-LICENSE`.

Later retained outputs also name REA 6.10.1/Ghidra 12.2. Fetch
`tools-current-linux-x64` when continuing that profile or its checkpoints.
It supplies Temurin JDK 25.0.5.1+2; Ghidra 12.2's own `application.properties`
requires Java25. Do not pair this REA profile with the older Ghidra/JDK.
Read `.research/toolchain-current/HISTORICAL_CHECKPOINT_NOTES.md`: it preserves
both the setup and a failed Maps checkpoint attempt. Installing the same versions
does not prove that failed checkpoint exists or can be recovered.

Use the same retained launcher with explicit provider paths and a separate root:

```sh
IOSMAPS_REA_ENTRY="$PWD/.research/toolchain-current/runtime/node_modules/rea-agents/scripts/rea.mjs" \
JAVA_HOME="$PWD/.research/toolchain-current/jdk" \
GHIDRA_INSTALL_DIR="$PWD/.research/toolchain-current/ghidra" \
.research/toolchain/node/bin/node scripts/rea-session.mjs "$PWD/.work/rea-current"
```

The short-TMPDIR and existing-session checks in [REA_SESSION](REA_SESSION.md)
still apply. Restore only a compatible, actually present checkpoint; preserve
its original before any format migration. Follow the selected runtime's own
checkpoint schema instead of guessing a restore flag.

For the existing Unicorn comparison scripts, see [ORACLES](ORACLES.md).

For unsupported platforms, use equivalent upstream tools only after recording
versions and validating a real known result; do not label an untested profile
supported. Upstream tools retain their licenses. See [SETUP](SETUP.md).
