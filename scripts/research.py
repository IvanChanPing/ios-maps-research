#!/usr/bin/env python3
"""Purpose: restore exact research packs and check the README contribution route.
Invocation: python3 scripts/research.py {doctor,fetch,smoke,docs,validate}.
Contract: standard library plus gh/zstd/C++; no global configuration writes, no
target execution or Android build. Archives and restored members are hash-checked.
Verification: run docs, fetch and smoke in a fresh supported checkout; validation
checks record structure only and never substitutes for independent AI review.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import platform
import re
import shutil
import subprocess
import sys
import tarfile
import urllib.request

ROOT = Path(__file__).resolve().parents[1]
WORK = ROOT / '.work'
RESTORE = ROOT / '.research'


def sha256(path):
    """Purpose: streaming artifact identity. Invocation: download/member checks.
    Contract: read all bytes, bounded memory. Verification: compare catalog digest.
    """
    h = hashlib.sha256()
    with path.open('rb') as source:
        for block in iter(lambda: source.read(1024 * 1024), b''):
            h.update(block)
    return h.hexdigest()


def catalog():
    return json.loads((ROOT / 'artifacts/catalog.json').read_text())


def asset(name, expected):
    """Purpose: authenticated release retrieval with an immutable identity check.
    Invocation: fetch; Contract: reuse only matching files, preserve interrupted
    downloads as partials; gh owns authentication. Optional mirror is transport
    only, never another dataset. Verification: full SHA256 before rename/use.
    """
    dest = WORK / 'downloads' / name
    dest.parent.mkdir(parents=True, exist_ok=True)
    if dest.exists():
        if sha256(dest) != expected:
            raise ValueError(f'Cached hash mismatch: {dest}; preserve and investigate')
        return dest
    partial = dest.with_name(dest.name + '.partial')
    if partial.exists():
        if sha256(partial) == expected:
            partial.rename(dest)
            return dest
        partial.rename(partial.with_name(partial.name + '.interrupted-' + str(partial.stat().st_mtime_ns)))
    mirror = os.environ.get('IOSMAPS_ASSET_BASE')
    if mirror:
        with urllib.request.urlopen(mirror.rstrip('/') + '/' + name) as source, partial.open('xb') as out:
            shutil.copyfileobj(source, out, 1024 * 1024)
    else:
        c = catalog()
        subprocess.run(['gh', 'release', 'download', c['release'], '--repo', c['repository'],
                        '--pattern', name, '--output', str(partial)], check=True)
    if sha256(partial) != expected:
        raise ValueError(f'Download hash mismatch: {partial}; retained for diagnosis')
    partial.rename(dest)
    return dest


def fetch(name):
    """Purpose: exact complete restoration without overwriting contributor edits.
    Invocation: fetch PACK; Contract: catalog-bound regular files and hardlinks
    materialized from already verified members with identical size/hash;
    unique identities/counts, no path traversal/symlinks; member hash before
    promotion. Existing matching members are reused and rechecked. Interrupted
    extraction is resumable; a differing local member blocks rather than clobbers.
    Verification: full compressed hash plus every member size/hash/count.
    """
    c = catalog()
    pack = c['packs'][name]
    invpath = asset(pack['inventory'], pack['inventory_sha256'])
    rows = json.loads(invpath.read_text())['files']
    expected = {r['path']: r for r in rows}
    if len(expected) != len(rows) or len(rows) != pack['members']:
        raise ValueError('Inventory duplicate/count mismatch')
    files = [asset(p['file'], p['sha256']) for p in pack['parts']]
    archive = WORK / 'downloads' / pack['file']
    if len(files) == 1:
        archive = files[0]
    elif not archive.exists():
        partial = archive.with_suffix(archive.suffix + '.assembling')
        with partial.open('wb') as out:
            for part in files:
                with part.open('rb') as source:
                    shutil.copyfileobj(source, out, 1024 * 1024)
        if sha256(partial) != pack['sha256']:
            raise ValueError('Reassembled archive hash mismatch')
        partial.rename(archive)
    if sha256(archive) != pack['sha256']:
        raise ValueError('Whole archive hash mismatch')
    RESTORE.mkdir(exist_ok=True)
    restored = set()
    with archive.open('rb') as source:
        proc = subprocess.Popen(['zstd', '-dc'], stdin=source, stdout=subprocess.PIPE)
        with tarfile.open(fileobj=proc.stdout, mode='r|') as stream:
            for member in stream:
                rel = Path(member.name)
                if not (member.isfile() or member.islnk()) or rel.is_absolute() or '..' in rel.parts:
                    raise ValueError(f'Unsafe archive member: {member.name}')
                if member.name not in expected or member.name in restored:
                    raise ValueError(f'Unlisted/duplicate member: {member.name}')
                row = expected[member.name]
                dest = RESTORE / rel
                if not dest.resolve().is_relative_to(RESTORE.resolve()) or dest.is_symlink():
                    raise ValueError(f'Unsafe destination: {dest}')
                link_source = None
                if member.islnk():
                    if member.linkname not in restored:
                        raise ValueError('Hardlink target must already be verified')
                    target_row = expected[member.linkname]
                    link_source = RESTORE / member.linkname
                    if (target_row['bytes'], target_row['sha256']) != (row['bytes'], row['sha256']):
                        raise ValueError('Hardlink identity mismatch')
                    if link_source.is_symlink() or not link_source.resolve().is_relative_to(RESTORE.resolve()):
                        raise ValueError('Unsafe hardlink target')
                elif member.size != row['bytes']:
                    raise ValueError(f'Member size mismatch: {member.name}')
                dest.parent.mkdir(parents=True, exist_ok=True)
                if dest.exists():
                    if sha256(dest) != row['sha256']:
                        raise ValueError(f'Local modification preserved: {dest}')
                else:
                    temp = dest.with_name(dest.name + '.restoring')
                    inp = link_source.open('rb') if link_source else stream.extractfile(member)
                    with inp, temp.open('wb') as out:
                        shutil.copyfileobj(inp, out, 1024 * 1024)
                    if sha256(temp) != row['sha256']:
                        raise ValueError(f'Member hash mismatch: {member.name}')
                    temp.chmod(0o755 if member.mode & 0o111 else 0o644)
                    temp.rename(dest)
                restored.add(member.name)
        proc.stdout.close()
        if proc.wait() != 0:
            raise ValueError('zstd did not complete')
    if restored != set(expected):
        raise ValueError(f'Missing {len(set(expected) - restored)} members')
    print(json.dumps({'pack': name, 'expected': len(expected), 'retrieved': len(restored),
                      'missing': 0, 'sha256': pack['sha256']}))


def doctor():
    """Purpose: expose prerequisites before work. Invocation: doctor.
    Contract: read-only, reports bootstrap and restored tool states separately;
    exit1 only for host prerequisites. Verification: run again after fetching.
    """
    required = ['git', 'zstd', 'c++', 'rg']
    if not os.environ.get('IOSMAPS_ASSET_BASE'):
        required.append('gh')
    missing = [name for name in required if not shutil.which(name)]
    result = {'python': platform.python_version(), 'platform': platform.platform(),
              'missing_host_tools': missing, 'restored_tools': {}}
    for name in ['bin/ipsw', 'node/bin/node', 'jdk/bin/java', 'ghidra/support/analyzeHeadless']:
        p = RESTORE / 'toolchain' / name
        result['restored_tools'][name] = str(p) if p.is_file() else 'fetch tools-linux-x64'
    print(json.dumps(result, indent=2))
    if sys.version_info < (3, 10) or missing:
        raise SystemExit(1)


def docs():
    """Purpose: enforce README reachability of every operational Markdown file.
    Invocation: docs (also CI); Contract: follows relative Markdown links, checks
    all destinations and anchors; external URLs excluded, restored history is
    indexed separately. Verification: receipt lists reached and missing docs.
    """
    candidates = {p.resolve() for folder in ['docs', 'templates', '.github']
                  for p in (ROOT / folder).rglob('*.md')}
    candidates.update({ROOT / 'README.md', ROOT / 'AGENTS.md'})
    seen, pending, errors = set(), [ROOT / 'README.md'], []
    while pending:
        path = pending.pop()
        if path in seen:
            continue
        seen.add(path)
        content = path.read_text()
        for link in re.findall(r'\[[^\]]*\]\(([^)]+)\)', content):
            if re.match(r'[a-z]+://', link):
                continue
            target, _, anchor = link.partition('#')
            dest = (path.parent / target).resolve() if target else path
            if not dest.is_relative_to(ROOT) or not dest.exists():
                errors.append(f'{path.relative_to(ROOT)} -> {link}')
                continue
            if anchor and dest.suffix == '.md':
                headings = re.findall(r'^#+ (.+)$', dest.read_text(), re.M)
                ids = [re.sub(r'[^\w\- ]', '', h.lower()).replace(' ', '-') for h in headings]
                if anchor not in ids:
                    errors.append(f'Unknown anchor: {link}')
            if dest in candidates:
                pending.append(dest)
    errors += ['Unreachable: ' + str(p.relative_to(ROOT)) for p in sorted(candidates - seen)]
    print(json.dumps({'documents': len(candidates), 'reachable': len(candidates & seen), 'errors': errors}, indent=2))
    if errors:
        raise SystemExit(1)


def validate(directory):
    """Purpose: reject incomplete contribution records before AI review.
    Invocation: validate research/TASK-ID; Contract: schema/paths/counts only,
    all task criteria required; never treats a declared pass as substantive proof.
    Verification: independent reviewer must replay and inspect evidence.
    """
    path = Path(directory).resolve()
    if not path.is_relative_to(ROOT / 'research'):
        raise ValueError('Contribution must be under research/')
    for filename in ['task.md', 'findings.md', 'verification.json']:
        if not (path / filename).is_file() or not (path / filename).stat().st_size:
            raise ValueError('Missing or empty ' + filename)
    record = json.loads((path / 'verification.json').read_text())
    task = record['task_id']
    criteria = json.loads((ROOT / 'artifacts/tasks.json').read_text())[task]['criteria']
    if path.name != task or not re.fullmatch('[a-f0-9]{64}', record['target_sha256']):
        raise ValueError('Task/target identity invalid')
    if not re.fullmatch('[a-f0-9]{40}', record['base_commit']):
        raise ValueError('A full base commit is required')
    if set(record['criteria']) != set(criteria):
        raise ValueError('Every task criterion must appear exactly once')
    def evidence_file(value):
        p = (path / value).resolve()
        if not p.is_relative_to(ROOT) or not p.is_file() or p.stat().st_size == 0:
            raise ValueError('Missing/unsafe evidence: ' + value)
    for key, item in record['criteria'].items():
        if item['status'] not in ['pass', 'fail', 'not_run', 'incomplete']:
            raise ValueError('Invalid status: ' + key)
        if item['status'] == 'pass' and not item['evidence']:
            raise ValueError('Pass requires evidence: ' + key)
        for value in item['evidence']:
            evidence_file(value)
    if not isinstance(record['remaining'], list) or not record['commands']:
        raise ValueError('Remaining array and actual command records required')
    for command in record['commands']:
        if not command['command'] or type(command['exit_status']) is not int:
            raise ValueError('Invalid command record')
        evidence_file(command['output'])
    print(json.dumps({'task': task, 'format': 'pass', 'ai_review': 'required',
                      'criteria': {k: v['status'] for k, v in record['criteria'].items()}}))


def main():
    """Purpose: explicit CLI dispatch. Invocation: script entry.
    Contract: errors remain failures with recovery location; no silent fallback.
    Verification: exercise actual commands against the published packs.
    """
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('command', choices=['doctor', 'fetch', 'smoke', 'docs', 'validate'])
    parser.add_argument('argument', nargs='?')
    args = parser.parse_args()
    if args.command in ['fetch', 'validate'] and args.argument is None:
        parser.error(args.command + ' requires an argument')
    if args.command == 'fetch':
        fetch(args.argument)
    elif args.command == 'validate':
        validate(args.argument)
    elif args.command == 'smoke':
        subprocess.run([sys.executable, str(ROOT / 'scripts/smoke_xy.py')], check=True)
    else:
        {'doctor': doctor, 'docs': docs}[args.command]()


if __name__ == '__main__':
    main()
