"""Scan EVERY manifest tileset at its deepest covered zoom over US residential blocks; count all-digit strings in each chapter."""
import re, collections
exec(open(__file__.replace('probe_us_numbers.py', 'probe_tiles.py')).read().split("places=")[0])
names = dict((int(v), k) for k, v in re.findall(r'([A-Z0-9_]+) = (\d+)', open('/tmp/addrprobe/stylenames.txt').read()))
places = {'brooklyn-parkslope': (40.6720, -73.9778), 'sf-noevalley': (37.7502, -122.4337)}
num = re.compile(rb'(?<![0-9A-Za-z])([0-9]{1,5}[A-Z]?)\x00')
for pname, (lat, lon) in places.items():
    for st in sorted(cands):
        url, ver, cov = cands[st][0]
        if not cov: continue
        z = max(b for a, b in cov)
        if z < 13: continue
        x, y = xy(lat, lon, z)
        try: body = get(st, z, x, y)
        except Exception as e: print(pname, st, names.get(st), z, 'ERR', str(e)[:50]); continue
        if body[:4] != b'VMP4': print(pname, st, names.get(st), z, 'non-VMP4', body[:4]); continue
        try: ch = chapters(body)
        except Exception as e: print(pname, st, names.get(st), z, 'chapter-err', str(e)[:40]); continue
        per = {}
        for t, d in ch:
            if t != 10: continue
            hits = num.findall(d)
            if hits: per[t] = (len(hits), [h.decode() for h in hits[:8]])
        allstr = [x.decode('utf-8','replace') for t, d in ch if t == 10 for x in d.split(b'\x00') if x][:12]
        print(pname, st, names.get(st), 'z', z, len(body), 'tags', [t for t, _ in ch], 'digit-strings', per, 'sample', allstr)
