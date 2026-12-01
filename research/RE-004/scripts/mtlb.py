import struct,sys,re,os
p=sys.argv[1]; out=sys.argv[2]; want=re.compile(sys.argv[3])
b=open(p,'rb').read(); assert b[:4]==b'MTLB', b[:4]
hdr=[struct.unpack_from('<Q',b,o)[0] for o in range(0x10,0x58,8)]
# find NAME tags
funcs=[]
for m in re.finditer(rb'NAME',b):
    i=m.start(); n=struct.unpack_from('<H',b,i+4)[0]; name=b[i+6:i+6+n].rstrip(b'\0').decode('latin1','replace')
    j=i+6+n; md=off=None
    while j<i+4000:
        tag=b[j:j+4]
        if tag==b'ENDT': break
        ln=struct.unpack_from('<H',b,j+4)[0]
        if tag==b'MDSZ': md=struct.unpack_from('<Q',b,j+6)[0]
        if tag==b'OFFT': off=struct.unpack_from('<3Q',b,j+6)
        j+=6+ln
    if md and off: funcs.append((name,md,off))
print('functions',len(funcs),'header',[hex(h) for h in hdr])
bases=[h for h in hdr if 0<h<len(b)]
for name,md,off in funcs:
    if not want.search(name): continue
    for base in bases:
        s=base+off[2]
        if s+4<len(b) and b[s:s+4] in (b'\xde\xc0\x17\x0b', b'BC\xc0\xde'):
            fn=os.path.join(out,re.sub(r'[^A-Za-z0-9_]','_',name)+'.bc'); open(fn,'wb').write(b[s:s+md]); print('OK',name,md,hex(s),fn); break
    else: print('NOBASE',name,md,off)
