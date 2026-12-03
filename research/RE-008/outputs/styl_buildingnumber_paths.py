"""Walk the decoded 24B156 STYL match tree and list every attribute path reaching a *BuildingNumber* style.
Input: decoded.pkl from the styl-decoder (match.py port of gss::StyleMatchingTreeNode::matchAttributes)."""
import pickle, sys, collections, json
D = pickle.load(open(sys.argv[1] if len(sys.argv) > 1 else '/tmp/iosmaps-claude/styl/decoded.pkl', 'rb'))
N = D['g']['nodes']; S = D['st']['styles']; CH = D['g']['chains']
targets = {i for i in range(len(S)) if 'BuildingNumber' in S[i]['name']}
out = []; sys.setrecursionlimit(100000)
def walk(i, path, seen):
    if i in seen: return
    n = N[i]
    if 'style' in n:
        if n['style'] in targets: out.append((n['style'], [p for p in path if p[1] != '*'], CH[n['endChain']]))
        return
    for v, c in n['children']: walk(c, path + [(n['attr'], v)], seen | {i})
    if n['undefined'] is not None: walk(n['undefined'], path + [(n['attr'], '*')], seen | {i})
walk(0, [], frozenset())
print(json.dumps({'paths': len(out),
  'attr5_attr6': {str(k): v for k, v in collections.Counter((tuple(p[0]), tuple(p[1])) for _, p, _ in out).items()},
  'styles_reached': sorted({S[s]['name'] for s, _, _ in out}),
  'base_style_directly_matched': any(s == 4868 for s, _, _ in out),
  'all': [{'style': s, 'name': S[s]['name'], 'path': p, 'endChain': c} for s, p, c in out]}, indent=1))
