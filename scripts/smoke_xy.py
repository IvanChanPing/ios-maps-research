"""Purpose: portable host-only smoke using the preserved XY acceptance logic.
Invocation: research.py smoke. Contract: extracted from original verify_native.py;
its unrelated historical NXYP-v1 block is intentionally not part of this test.
Compile our source only, compare unchanged real fixtures; no original execution.
Verification: writes command/output receipt under .work/smoke; fails on mismatch.
"""
import json
from pathlib import Path
import struct
import subprocess


def f32(value):
    return struct.unpack("f", struct.pack("f", value))[0]


def verify(xy_tool, directory):
    """Purpose: reuse the retained original XY acceptance comparison only.
    Invocation: smoke; Contract: exact real vertices/ranges, no changed fixture.
    Verification: 14893 retained vertices; full tile NXYP test is separate.
    """
    root = Path(directory)
    decoded = root / "native-standard-z12-1205-1539-decoded"
    total = 0
    for fixture in sorted(decoded.glob("*.bin.vertices.json")):
        expected = json.loads(fixture.read_text())
        rows = subprocess.check_output(
            [xy_tool, str(decoded / expected["source"])], text=True
        ).splitlines()
        assert list(map(int, rows[0].split()[1:])) == [
            expected["shape_count"], expected["vertex_count"], expected["consumed_bytes"]
        ]
        shapes = [list(map(int, row.split()[1:])) for row in rows if row.startswith("S ")]
        assert shapes == [[s["start"], s["count"]] for s in expected["shapes"]]
        vertices = [row.split()[1:] for row in rows if row.startswith("V ")]
        assert len(vertices) == expected["vertex_count"]
        for actual, wanted in zip(vertices, expected["quantized_vertices"]):
            assert list(map(int, actual[:3])) == wanted
            for axis in range(2):
                assert f32(float(actual[axis + 3])) == f32(
                    f32(wanted[axis]) / f32(expected["coordinate_denominator"])
                )
        total += len(vertices)
    assert total == 14893
    print("XY: 14893 vertices and 963 shape ranges match retained real data")


if __name__ == "__main__":
    root = Path(__file__).resolve().parents[1]
    source = root / '.research/project/renderer-core'
    work = root / '.work/smoke'
    work.mkdir(parents=True, exist_ok=True)
    tool = work / 'inspect_xy'
    command = ['c++', '-std=c++17', '-O2', str(source / 'native_tile.cpp'),
               str(source / 'inspect_xy.cpp'), '-o', str(tool)]
    build = subprocess.run(command, text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    (work / 'build.txt').write_text(build.stdout or 'Compiler exit 0; no output\n')
    build.check_returncode()
    verify(str(tool), str(root / '.research/project/codex-review/tile-data'))
    receipt = {'command': command, 'exit_status': build.returncode,
               'xy_vertices': 14893, 'status': 'pass', 'scope': 'retained XY fixtures only'}
    (work / 'receipt.json').write_text(json.dumps(receipt, indent=2) + '\n')
    print(json.dumps(receipt))
