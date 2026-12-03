import sys, json; sys.path.insert(0, sys.argv[1] if len(sys.argv) > 1 else '/root/agent-work/projects/iosmaps-rea/codex-review/styl-decoder-claude')
import compile_styles as C
print(json.dumps({st: [(z, C.resolve(st, z).get(91)) for z in range(10, 24)] for st in (4928, 4930)}))
