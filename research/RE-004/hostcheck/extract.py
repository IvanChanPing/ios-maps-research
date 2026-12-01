import re,sys
def ext(path, tag):
    s=open(path).read()
    shs=re.findall(r'compile\(GLES30\.GL_(VERTEX|FRAGMENT)_SHADER, """(.*?)"""\)', s, re.S)
    out=[]
    for i,(kind,src) in enumerate(shs):
        src=src.replace('${AppleFlyoverSource.MAX_SPLAT_GROUPS - 1}','23').replace('${AppleFlyoverSource.MAX_SPLAT_GROUPS}','24')
        assert '${' not in src, src
        fn=f'{tag}_{i}_{kind[0].lower()}.glsl'; open(fn,'w').write(src.strip()+'\n'); out.append(fn)
    print(tag, out)
ext(sys.argv[1],'old'); ext(sys.argv[2],'new')
