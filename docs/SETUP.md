# Set up and verify your workspace

Required: Python 3.10+, a supported shell, Git, and GitHub CLI authenticated with
access to this repository. Linux x86-64 is the supplied analysis-tool profile.
The documentation and retained evidence remain readable on other platforms;
do not pretend a Linux executable works there. See [TOOLCHAIN.md](TOOLCHAIN.md).

1. Run `python3 scripts/research.py doctor`. Read every missing prerequisite.
2. Run `python3 scripts/research.py fetch research` and
   `python3 scripts/research.py fetch claude-scratch`.
   Also run `python3 scripts/research.py fetch supplement` for the additional
   lane resources and preserved source dependency lockfile.
   Run `python3 scripts/research.py fetch comparisons` to restore the previously
   evaluated external decoder, older decompiles, comparison outputs and notes.
3. Run `python3 scripts/research.py fetch tools-linux-x64` for the supplied native
   tool profile. Run `python3 scripts/research.py doctor` again.
4. Run `python3 scripts/research.py smoke`. This performs a host C++ check, never
   an Android build. Install your OS's C++ compiler if the doctor identifies it
   as missing and your environment permits installation.
5. Continue immediately to [PRIOR_WORK.md](PRIOR_WORK.md) and
   [WORKFLOW.md](WORKFLOW.md). Installation alone does not complete the task.

Packs restore under `.research/`; generated tools/results go in `.work/`.
Downloads are authenticated using `gh release download`; no tokens are committed.
For an isolated evaluator, `IOSMAPS_ASSET_BASE` may name an authenticated read-only
asset mirror supplied by the harness. The same catalog hashes remain mandatory.
It is a transport substitution, not a substitute dataset.

Original inputs can be large. Fetch `original-inputs` when the selected task needs
the complete dyld cache/resources. Extracted GeoServices/VectorKit targets already
exist in the research pack. Restore only the required packs initially; all packs
remain catalogued and available. See [RECOVERY.md](RECOVERY.md) on mismatch,
interruption, unsupported platform, missing access, or a live analysis lock.
