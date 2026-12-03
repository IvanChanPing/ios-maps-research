"""Wider US census: tilesets 13/68/56 at z17 (3x3 tiles per city): type-190/191 points and purely numeric labels."""
import collections, hashlib, re
exec(open(__file__.replace('probe_us_cities.py', 'probe_tiles.py')).read().split("places=")[0])
cities = {'sf-mission': (37.7599, -122.4148), 'la-silverlake': (34.0869, -118.2702), 'seattle-capitol': (47.6253, -122.3222),
          'chicago-lincolnpark': (41.9214, -87.6513), 'boston-backbay': (42.3503, -71.0810), 'austin-downtown': (30.2672, -97.7431),
          'cupertino': (37.3230, -122.0322), 'manhattan-uws': (40.7870, -73.9754), 'miami-beach': (25.7907, -80.1300),
          'denver-capitolhill': (39.7316, -104.9759), 'dc-dupont': (38.9097, -77.0434), 'portland-pearl': (45.5270, -122.6826)}
seen = set(); tot = collections.Counter()
for name, (lat, lon) in cities.items():
    cx, cy = xy(lat, lon, 17)
    row = collections.Counter(); ex = []
    for dx in (-1, 0, 1):
        for dy in (-1, 0, 1):
            for st in (13, 68, 56):
                try: body = get(st, 17, cx + dx, cy + dy)
                except Exception as e: row['err'] += 1; continue
                h = hashlib.sha256(body).hexdigest()
                if (st, h) in seen: row['dup'] += 1; continue
                seen.add((st, h))
                ch = chapters(body); strings = next((d for t, d in ch if t == 10), b'')
                for t, d in ch:
                    if t != 30: continue
                    p = decode(d, strings)
                    for r in p['records']:
                        ty = r['attributes'].get(6); nm = r['names'][0][0] if r['names'] else ''
                        if ty in (190, 191): row[f't{ty}'] += 1; ex.append((st, ty, nm))
                        if re.fullmatch(r'[0-9]{1,5}[A-Za-z]?(-[0-9]{1,5})?', nm): row['numeric'] += 1; ex.append((st, ty, nm))
                    row['pts'] += p['count']
    tot.update(row)
    print(name, dict(row), ex[:8])
print('TOTAL', dict(tot))
