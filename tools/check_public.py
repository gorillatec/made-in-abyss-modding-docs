"""Reject local paths, credentials and oversized binaries in the public export."""
from pathlib import Path
import re

ROOT=Path(__file__).resolve().parents[1]
PRIVATE=re.compile(rb'(?i)(?:[A-Z]:[\\/]{1,2}(?:Users|Codex|AbyssCoopBuild|Documents|SteamLibrary|Program Files)[\\/]|/Users/[A-Za-z0-9._-]+/|/home/[A-Za-z0-9._-]+/|codex://threads/|\bghp_[a-z0-9]{30,}\b|\bgithub_pat_[a-z0-9_]{40,}\b|\bauthorization:\s*bearer\s+\S+)')
FORBIDDEN={'.sqlite','.exe','.dll','.pak','.rar','.zip','.uasset','.umap','.uexp','.ubulk'}

def main():
    issues=[];count=0
    for root in (ROOT/'public-data', ROOT/'summary-data'):
        for p in root.rglob('*'):
            if not p.is_file():continue
            count+=1
            if p.is_symlink() or p.suffix.lower() in FORBIDDEN or p.stat().st_size>=100_000_000:
                issues.append(str(p.relative_to(ROOT)));continue
            if PRIVATE.search(p.read_bytes()):issues.append(str(p.relative_to(ROOT)))
    if issues:raise SystemExit('Public export needs review: '+', '.join(issues[:15]))
    print('Public export checked:',count,'files.')
if __name__=='__main__':main()
