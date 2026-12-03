"""Second sample: other cities, z17/z18, tilesets 13 and 68; counts point types 190/191. Run beside probe_tiles.py."""
exec(open(__file__.replace('probe_cities.py', 'probe_tiles.py')).read().split("places=")[0])
print({s: cands[s][0][2] for s in (13, 68)})
places = {'berlin': (52.5200, 13.4050), 'paris': (48.8606, 2.3376), 'london': (51.5145, -0.1340), 'tokyo-nakano': (35.7074, 139.6638), 'osaka': (34.6687, 135.5013), 'seoul': (37.5665, 126.9780), 'taipei': (25.0330, 121.5654)}
for pname, (lat, lon) in places.items():
    for z in (17, 18):
        x, y = xy(lat, lon, z)
        for st in (13, 68):
            url, ver, cov = cands[st][0]
            if not any(a <= z <= b for a, b in cov): print(pname, z, st, 'not covered'); continue
            body = get(st, z, x, y)
            ch = chapters(body); strings = next((d for t, d in ch if t == 10), b'')
            for t, d in ch:
                if t != 30: continue
                p = decode(d, strings)
                hit = [(r['names'][:1], r['attributes'].get(6)) for r in p['records'] if r['attributes'].get(6) in (190, 191)]
                print(pname, z, st, 'pts', p['count'], '190:', sum(h[1] == 190 for h in hit), '191:', sum(h[1] == 191 for h in hit), hit[:4])
