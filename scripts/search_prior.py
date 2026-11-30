"""Purpose: reproduce the existing RE-001 prior-work search without huge inline dumps.
Invocation: python3 scripts/search_prior.py > .work/re001-sources.json.
Contract: adapts the already exercised contribution search; reads restored packs,
uses ripgrep for the five task anchors, records whole-file hashes and observed
evidence metadata. It neither supplies findings nor proves function behavior.
Verification: run against the real retained packs and inspect every matched record.
"""
import hashlib
import json
from pathlib import Path
import subprocess
import sys


def main():
    """Purpose: emit an auditable bounded search index for the task's census.
    Invocation: script entry; Contract: all matching filenames, command, status
    and stderr retained; missing roots or read errors fail, never silently omit.
    Malformed historical JSON is recorded explicitly as a failed parse, not lost.
    Evidence metadata is copied as data; authors still classify matches and
    examine the complete selected body before behavioral claims.
    Verification: real-pack result includes the retained hp_readLabel record;
    compare record identities with the underlying JSON and broader file list.
    """
    root = Path(__file__).resolve().parents[1]
    names = ['readPois', 'readLabels', 'hp_readLabel', 'readPoisAddendum', 'decodeLocalizations']
    addresses = ['1905c95f4', '192f9a70c', '1905ac334', '192f9bcfc', '192f9748c']
    folders = ['.research/project/codex-review/evidence',
               '.research/project/claude-review/evidence',
               '.research/project/codex-review/engine-stage123/geoservices',
               '.research/project/codex-review/styl-decoder-claude',
               '.research/project/rea/ci-app3', '.research/project/rea/ci-ui',
               '.research/project/docs', '.research/scratch/claude', '.research/comparisons']
    command = ['rg', '-l', '-i', '--text']
    for glob in ['*.json', '*.c', '*.s', '*.txt', '*.md']:
        command += ['-g', glob]
    command += ['|'.join(names + addresses), *folders]
    result = subprocess.run(command, cwd=root, text=True, capture_output=True)
    rows = []
    for filename in result.stdout.splitlines():
        data = (root / filename).read_bytes()
        row = {'path': filename, 'bytes': len(data), 'sha256': hashlib.sha256(data).hexdigest(),
               'matched_terms': [term for term in names + addresses if term.lower().encode() in data.lower()]}
        if filename.endswith('.json'):
            try:
                document = json.loads(data)
            except json.JSONDecodeError as error:
                row['json_parse_error'] = str(error)
            else:
                record = document.get('structuredContent', {}) if isinstance(document, dict) else {}
                if not isinstance(record, dict):
                    record = {}
                row['record_metadata'] = {key: record[key] for key in
                    ['evidence_id', 'operation', 'parameters', 'subject', 'provider', 'limitations'] if key in record}
                row['body_bytes'] = len(record['normalized_result'].encode()) if isinstance(record.get('normalized_result'), str) else None
        rows.append(row)
    print(json.dumps({'command': command, 'exit_status': result.returncode, 'stderr': result.stderr,
                      'matched_files': len(rows), 'files': rows,
                      'scope': 'Listed text roots and suffixes only; complete symbol/function indexes are checked separately; no behavioral or absence proof.'}, indent=2))
    if result.returncode > 1:
        raise SystemExit(result.returncode)


if __name__ == '__main__':
    main()
