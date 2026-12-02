#!/usr/bin/env python3
"""Extract REA procedure_pseudo_code text from raw/rea/*.json into .c files (line numbers cited in findings.md
refer to these files, WARNING lines included). Usage: python3 scripts/extract_pseudo.py raw/rea OUTDIR"""
import json, os, sys
src, out = sys.argv[1], sys.argv[2]
os.makedirs(out, exist_ok=True)
for f in sorted(os.listdir(src)):
    if not f.endswith('.json'):
        continue
    d = json.load(open(os.path.join(src, f))).get('structuredContent', {})
    r = d.get('normalized_result')
    txt = r if isinstance(r, str) else json.dumps(r, indent=1)
    p = os.path.join(out, f[:-5] + '.c')
    open(p, 'w').write(txt)
    print(f"{f}\t{d.get('operation')}\t{json.dumps(d.get('parameters'))}\t{d.get('evidence_id')}\t{txt.count(chr(10))+1} lines")
