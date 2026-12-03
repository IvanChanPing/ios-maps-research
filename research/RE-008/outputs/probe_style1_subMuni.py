"""Tileset 1 (the base tile the app already fetches) chapter-30 point census + STYL styles for Japanese address levels 181/182/189."""
import pickle, sys, collections
D = pickle.load(open('/tmp/iosmaps-claude/styl/decoded.pkl', 'rb')); N = D['g']['nodes']; S = D['st']['styles']
sys.setrecursionlimit(100000); hits = collections.Counter()
def walk(i, path, seen):
    if i in seen: return
    n = N[i]
    if 'style' in n:
        d = dict(p for p in path if p[1] != '*')
        if d.get(5) == 3 and d.get(6) in (181, 182, 189): hits[(d[6], S[n['style']]['name'])] += 1
        return
    for v, c in n['children']: walk(c, path + [(n['attr'], v)], seen | {i})
    if n['undefined'] is not None: walk(n['undefined'], path + [(n['attr'], '*')], seen | {i})
walk(0, [], frozenset())
for k, v in sorted(hits.items()): print('STYL', k, v)
exec(open(__file__.replace('probe_style1_subMuni.py', 'probe_tiles.py')).read().split("places=")[0])
print('style1 coverage', cands[1][0][2])
seen_hash = {}
for name, (lat, lon) in {'shinjuku': (35.6938, 139.7034), 'osaka': (34.6687, 135.5013), 'nyc': (40.7484, -73.9857), 'berlin': (52.52, 13.405), 'london': (51.5145, -0.1340)}.items():
    for z in (12, 14):
        x, y = xy(lat, lon, z); body = get(1, z, x, y)
        hh = __import__('hashlib').sha256(body).hexdigest()[:12]
        if hh in seen_hash: print('DUPLICATE-TILE', name, z, x, y, hh, 'same as', seen_hash[hh]); continue
        seen_hash[hh] = (name, z, x, y)
        ch = chapters(body); strings = next((d for t, d in ch if t == 10), b'')
        for t, d in ch:
            if t != 30: continue
            p = decode(d, strings); ty = collections.Counter(r['attributes'].get(6) for r in p['records'])
            ex = {k: [r['names'][0][0] for r in p['records'] if r['attributes'].get(6) == k][:6] for k in (181, 182, 189)}
            print(name, 'z', z, x, y, hh, 'pts', p['count'], {k: ty.get(k, 0) for k in (181, 182, 189, 190, 191)}, ex)
