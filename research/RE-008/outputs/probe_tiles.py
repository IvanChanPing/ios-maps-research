import importlib.util, json, math, collections, sys, struct
from pathlib import Path
COL='/mnt/HC_Volume_105518598/agent-work/worktrees/iosmaps-native-poi/renderer-core/collect_native_poi_bundle.py'
sp=importlib.util.spec_from_file_location('c',COL); c=importlib.util.module_from_spec(sp); sp.loader.exec_module(c)
src=open('/mnt/HC_Volume_105518598/agent-work/iosmaps-auto-tmp/poi_style_pairs_onepass_20261203.py').read()
ns={}; exec(src.split('seen = set()')[0].replace("COLLECTOR = ROOT / 'worktrees/iosmaps-native-colors-codex/renderer-core/collect_native_poi_bundle.py'","COLLECTOR = Path('%s')"%COL), ns)
decode, chapters = ns['decode'], ns['chapters']
man=c.fetch(c.MANIFEST_URL,{},c.MAX_MANIFEST); root=c.fields(man); token=c.one(root,30).decode()
cands={}
for num,payload in root:
    if num!=2: continue
    row=c.fields(payload); st=c.one(row,3)
    if c.one(row,6)!=0 or c.one(row,7)!=2: continue
    vr=c.fields(c.one(row,5)); cov=[c.fields(v) for k,v in vr if k==2]
    cands.setdefault(st,[]).append((c.one(row,1).decode(),str(c.one(vr,1)),[(c.one(e,5),c.one(e,6)) for e in cov]))
import hashlib, random, string, time, base64, urllib.parse, subprocess
def accesskey(url):
    """Apple CDN accessKey URL signing (P1+P2+random p3, AES-256-CBC zero IV); fallback when a tile returns 403."""
    P1="4cjLaD4jGRwlQ9U"; P2="72xIzEBe0vHBmf9"; p3=''.join(random.choice(string.ascii_letters+string.digits) for _ in range(16))
    key=hashlib.sha256((P1+P2+p3).encode()).digest(); sid=''.join(random.choice(string.digits) for _ in range(40)); ts=int(time.time())+4200
    sp=urllib.parse.urlsplit(url); sep='&' if sp.query else '?'
    pt=(sp.path+('?'+sp.query if sp.query else '')+sep+'sid='+sid+str(ts)+p3).encode(); pad=16-len(pt)%16; pt+=bytes([pad])*pad
    ct=subprocess.run(['openssl','enc','-aes-256-cbc','-K',key.hex(),'-iv','00'*16,'-nopad'],input=pt,capture_output=True).stdout
    return url+sep+'sid='+sid+'&accessKey='+f"{ts}_{p3}_"+urllib.parse.quote(base64.b64encode(ct).decode(),safe='')
def get(st,z,x,y):
    url,ver,cov=cands[st][0]; h=c.tile_headers(url,ver,token,st,z,x,y)
    url=url+('&' if '?' in url else '?')+f'z={z}&x={x}&y={y}'  # edge cache ignored XYZ headers once; key the URL by tile
    try: return c.fetch(url,h,c.MAX_TILE)
    except Exception as e:
        if '403' not in str(e): raise
        return c.fetch(accesskey(url),h,c.MAX_TILE)
def xy(lat,lon,z):
    n=1<<z; x=int((lon+180)/360*n); r=math.radians(lat); y=int((1-math.asinh(math.tan(r))/math.pi)/2*n); return x,y
places={'tokyo-shinjuku':(35.6938,139.7034),'tokyo-setagaya':(35.6464,139.6532),'nyc-control':(40.7484,-73.9857)}
out=[]
for pname,(lat,lon) in places.items():
  for z in (16,17):
    x,y=xy(lat,lon,z)
    for st in (13,56,68):
        url,ver,cov=cands[st][0]
        if not any(a<=z<=b for a,b in cov): continue
        try: body=get(st,z,x,y)
        except Exception as e: out.append((pname,z,st,'FETCH-ERR',type(e).__name__,str(e)[:80])); continue
        if body[:4]!=b'VMP4': continue
        ch=chapters(body); strings=next((d for t,d in ch if t==10),b'')
        for t,d in ch:
            if t!=30: continue
            try: p=decode(d,strings)
            except Exception as e: out.append((pname,z,st,'decode-err',str(e)[:60])); continue
            types=collections.Counter(r['attributes'].get(6) for r in p['records'])
            hit=[(r['names'][:1], r['attributes']) for r in p['records'] if r['attributes'].get(6) in (190,191)]
            out.append((pname,z,st,p['count'],types.get(190,0),types.get(191,0),hit[:3]))
            Path(f'/tmp/addrprobe/{pname}-s{st}-z{z}-{x}-{y}.vmp4').write_bytes(body)
for o in out: print(o)
print('styles w/ size2 scale0:',sorted(cands))
