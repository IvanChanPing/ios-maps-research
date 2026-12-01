"""RE-004 replay: read the splat constants from raw R3D tile bodies and compare them with what Apple's own
r3d_world_read_mem wrote (Unicorn oracle JSON, raw_world_hex) for the same tile.
Usage: python3 check_tile_constants.py <tile.bin> <oracle.json> [...pairs]
Field layout checked: R3D v2 top TLV [1,2,3]; splat group (top tag 1, skip 1 byte) = TLV tags [1,1,4,2,3];
field[1] (tag 1, 106 B): f32 @+98 = world+0x40 (alphaConcentration), f32 @+102 = world+0x44 (base);
field[2] (tag 4, 24 B): 3 f32 = world+0x3c8 (lightDir), 3 f32 = world+0x3d4 (specularLight)."""
import json, struct, sys
def leb(b, p):
    n = s = 0
    while True:
        x = b[p]; p += 1; n |= (x & 127) << s; s += 7
        if x < 128: return n, p
def tlv(b, s, e):
    o = []; p = s
    while p < e:
        t, p = leb(b, p); l, p = leb(b, p); o.append((t, p, l)); p += l
    return o
ok = True
args = sys.argv[1:]
for tile, oracle in zip(args[0::2], args[1::2]):
    b = open(tile, 'rb').read(); assert b[:4] == bytes.fromhex('3d96592e')
    top = tlv(b, 11, len(b)); assert [t[0] for t in top] == [1, 2, 3]
    a = tlv(b, top[0][1] + 1, top[0][1] + top[0][2]); assert [t[0] for t in a] == [1, 1, 4, 2, 3]
    assert a[1][2] == 106 and a[2][2] == 24
    c, base = struct.unpack_from('<2f', b, a[1][1] + 98); light = struct.unpack_from('<6f', b, a[2][1])
    w = bytes.fromhex(json.load(open(oracle))['raw_world_hex'])
    oc, obase = struct.unpack_from('<2f', w, 0x40); od = struct.unpack_from('<3f', w, 0x3c8); osp = struct.unpack_from('<3f', w, 0x3d4)
    match = (c, base) == (oc, obase) and light == od + osp
    ok &= match
    print(json.dumps({'tile': tile.split('/')[-1], 'tile_c': c, 'tile_base': base, 'alphaPreFactor_powf': base ** c,
                      'tile_lightDir': light[:3], 'tile_specularLight': light[3:], 'oracle_world_0x40': [oc, obase],
                      'oracle_0x3c8': od, 'oracle_0x3d4': osp, 'bit_equal': match}))
sys.exit(0 if ok else 1)
