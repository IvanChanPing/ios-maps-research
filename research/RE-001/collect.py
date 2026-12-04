"""Replay the bounded original-byte inspection from the repository root."""
import hashlib, json, pathlib, shlex, subprocess
root = pathlib.Path(__file__).resolve().parents[2]
work = pathlib.Path(__file__).resolve().parent
raw = work / 'raw'
ipsw = '.research/toolchain/bin/ipsw'
target = '.research/project/codex-review/engine-stage123/targets/GeoServices'
commands = []
def run(args, name):
    p = subprocess.run(args, cwd=root, capture_output=True)
    (raw / name).write_bytes(p.stdout)
    (raw / (name + '.stderr')).write_bytes(p.stderr)
    commands.append(dict(command=shlex.join(args), exit_status=p.returncode, output='raw/' + name))
    if p.returncode: raise RuntimeError((args, p.returncode))
run([ipsw, 'version'], 'ipsw-version.txt')
run([ipsw, '--no-color', 'macho', 'info', target, '--header', '--loads'], 'image-info.txt')
run([ipsw, '--no-color', 'macho', 'disass', target, '--vaddr', '0x1905ac334', '--count', '110', '--quiet'], 'hp_readLabel.s')
run(['python3', 'scripts/research.py', 'doctor'], 'doctor.json')
run(['python3', 'scripts/research.py', 'smoke'], 'smoke.txt')
run(['gh','pr','list','--repo','IvanChanPing/ios-maps-research','--state','all','--limit','1000','--json','number,title,state,isDraft,url'], 'pr-list.json')
run(['gh','search','issues','RE-001','--repo','IvanChanPing/ios-maps-research','--include-prs','--limit','1000','--json','number,title,state,url'], 'issue-search.json')
files = [target, ipsw, '.research/project/codex-review/engine-stage123/geoservices/evidence/native-feature-label-record.json', '.research/scratch/claude/ev-native-feature-label-record-0.c', '.research/scratch/claude/readPois.s', '.research/scratch/claude/readPois.err', '.research/scratch/claude/fetchlab/s13z16.bin', '.research/comparisons/vmp4cmp/cmp.out']
identities=[]
for name in files:
    p=root/name
    identities.append(dict(path=name,bytes=p.stat().st_size,sha256=hashlib.sha256(p.read_bytes()).hexdigest()))
(raw/'identities.json').write_text(json.dumps(identities,indent=2)+'\n')
(raw/'replay-commands.json').write_text(json.dumps(commands,indent=2)+'\n')
print(json.dumps({'commands':len(commands),'identities':len(identities),'status':'pass'}))
