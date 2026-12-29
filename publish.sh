#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
if [ -n "$(git status --porcelain)" ]; then
  echo "Commit source changes before publishing." >&2
  exit 1
fi
remote="$(git remote get-url origin)"
deploy="$(mktemp -d "${TMPDIR:-/tmp}/igordrbob-deploy.XXXXXXXX")"
trap 'rm -rf "$deploy"' EXIT
heads="$(git ls-remote --heads origin refs/heads/gh-pages)"
if [ -n "$heads" ]; then
  git clone --quiet --single-branch --branch gh-pages "$remote" "$deploy"
else
  git -C "$deploy" init -q -b gh-pages
  git -C "$deploy" remote add origin "$remote"
fi
# Quarto's output directory is generated, never a source of record.
rm -rf _site
quarto render
cp CNAME .nojekyll _site/
python3 - "$deploy" <<'PY'
import datetime, hashlib, json, pathlib, sys
site = pathlib.Path('_site')
previous = pathlib.Path(sys.argv[1]) / 'menagerie-publication.json'
h = hashlib.sha256()
for f in sorted(site.rglob('*')):
    if f.is_file():
        h.update(f.relative_to(site).as_posix().encode() + b'\0')
        h.update(hashlib.sha256(f.read_bytes()).digest())
digest = h.hexdigest()
old = json.loads(previous.read_text()) if previous.exists() else {}
stamp = old['updated_at_utc'] if old.get('sha256') == digest else datetime.datetime.now(datetime.timezone.utc).strftime('%Y-%m-%d %H:%M UTC')
index = site / 'index.html'
s = index.read_text()
assert 'PUBLICATION_TIMESTAMP_UTC' in s, 'Publication timestamp placeholder missing'
index.write_text(s.replace('PUBLICATION_TIMESTAMP_UTC', stamp))
(site / 'menagerie-publication.json').write_text(json.dumps({'sha256': digest, 'updated_at_utc': stamp}, indent=2)+'\n')
print(f'Updated on: {stamp}')
PY
rsync -a --delete --exclude=.git _site/ "$deploy/"
git -C "$deploy" add -A
if git -C "$deploy" diff --cached --quiet; then
  echo "Published content unchanged; no new deployment."
  exit 0
fi
git -C "$deploy" commit -m "Publish Igor & Dr Bob website"
git -C "$deploy" push origin gh-pages
