import struct,glob,re,sys,os
D,W=sys.argv[1],sys.argv[2]
maps=[]
for f in sorted(glob.glob(D+"/dyld_shared_cache_arm64e*")):
    if f.endswith((".map",".symbols",".atlas")): continue
    b=open(f,'rb').read(0x200); mo,mc=struct.unpack_from("<II",b,0x10)
    fh=open(f,'rb'); fh.seek(mo); mb=fh.read(mc*32)
    for i in range(mc):
        a,s,o,_,_=struct.unpack_from("<QQQII",mb,i*32); maps.append((a,s,o,f))
def rd(va,n):
    for a,s,o,f in maps:
        if a<=va<a+s:
            with open(f,'rb') as fh: fh.seek(o+va-a); return fh.read(n)
    return None
def cstr(va):
    b=rd(va,200); return b.split(b'\0')[0].decode(errors='replace') if b else '?'
def ptr(va):
    v=struct.unpack("<Q",rd(va,8))[0]
    return 0x180000000+((v&0xffffffff) if v>>63 else (v&0xfffffffff))
def adrp(ins,pc):
    imm=((ins>>29)&3)|(((ins>>5)&0x7ffff)<<2)
    if imm&(1<<20): imm-=1<<21
    return (pc&~0xfff)+(imm<<12)
syms={}
for f in glob.glob(W+"/*.syms"):
    for l in open(f):
        m=re.match(r'(0x[0-9a-f]+):\s+\S+\s+(\S+)',l)
        if m: syms[int(m.group(1),16)]=m.group(2)
def decode(pc,depth=0):
    b=rd(pc,16)
    if not b: return "unmapped"
    i=struct.unpack("<4I",b)
    if (i[0]&0x9f000000)==0x90000000:
        page=adrp(i[0],pc); rd0=i[0]&31
        if (i[1]&0xffc00000)==0xf9400000:   # ldr Xn,[Xm,#imm]
            addr=page+((i[1]>>10)&0xfff)*8
            if rd0==1:   # selector stub: x1=sel
                sel=cstr(ptr(addr)); return "objc_msgSend$"+sel
            t=ptr(addr); return syms.get(t, "?target "+hex(t))
        if (i[1]&0xffc00000)==0x91000000:   # add -> direct
            t=page+((i[1]>>10)&0xfff)
            if rd0==1: return "objc_msgSend$"+cstr(t)
            return syms.get(t, "?direct "+hex(t))
    if (i[0]&0x9f000000)==0x10000000 and (i[1]&0xffe00000)==0xd2800000 and i[3]==0xd61f0200:   # adr x16; mov x17,#k; add x16,x16,x17,lsl#sh; br x16
        imm=((i[0]>>29)&3)|(((i[0]>>5)&0x7ffff)<<2)
        if imm&(1<<20): imm-=1<<21
        k=(i[1]>>5)&0xffff; sh=(i[2]>>10)&0x3f
        t=pc+imm+(k<<sh); return syms.get(t, "?adrjmp "+hex(t))
    if (i[0]&0xfc000000)==0x14000000 and depth<2:  # b
        off=i[0]&0x3ffffff; off-= (1<<26) if off&(1<<25) else 0
        return decode(pc+off*4,depth+1)
    return "?insn "+" ".join("%08x"%x for x in i)
for a in sys.argv[3:]:
    print(a, decode(int(a,16)))
