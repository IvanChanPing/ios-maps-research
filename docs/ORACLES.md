# Reuse existing function-oracle work

Read [PRIOR_WORK](PRIOR_WORK.md), [COMPARISONS](COMPARISONS.md), and the actual
oracle script before running it. RE-001 does not require an oracle run. Preserve
the existing outputs and comparison receipts; rerun only for a concrete changed
input, implementation claim or unresolved question.

The `claude-scratch` pack contains `emu_tmesh.py`, `emu_poly.py`, Python ports,
original blobs and saved oracle results under `.research/scratch/claude/`.
The `oracle-python` pack preserves the existing Unicorn distribution metadata
version2.1.1 and its Linux x86-64 native library. The copied module reports
`unicorn.__version__` as2.1.0; this observed distinction is preserved, not silently
rewritten. Original environment Python was3.12.3. Verify the distribution and
module actually imported before a run:

```sh
python3 scripts/research.py fetch oracle-python
PYTHONPATH="$PWD/.research/oracle-python" python3 -c \
  'import unicorn, importlib.metadata; print(unicorn.__file__, unicorn.__version__, importlib.metadata.version("unicorn"))'
```

Both archived emulator scripts contain an author-machine absolute `IMG` constant.
Copy the selected script into your task's writable work directory and replace
only that constant with the absolute restored GeoServices path. Record that
one-line portability diff and the original/copy hashes. Keep the archived script
unchanged. Read the complete script for any other input dependency before launch;
do not execute old `autostub` automation to invent a missing foreign call.

Before a replay, record target/hash, function address, exact retained blob/hash,
the saved expected output, what discrepancy means, and the stopping condition.
Run the copied script with the restored Unicorn directory on PYTHONPATH and the
actual input/output arguments stated in its header. The scripts emulate selected
original ARM64 instructions with explicit stubs; they do not launch Maps or prove
whole-app behavior. A missing stub, unsupported instruction, timeout or differing
output is an unresolved observation. Preserve it and investigate the original
function before changing a port or emulator assumption.

The original machine's36/36 tmesh and3/3 polyline results remain historical
receipts until reproduced. A successful Unicorn import alone does not rerun them.
Save any new complete comparison using [EVIDENCE](EVIDENCE.md), then
[SUBMIT](SUBMIT.md).
