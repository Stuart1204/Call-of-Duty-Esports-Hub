#!/bin/sh
# Publish local data edits to the live site.
# Usage: ./publish.sh "optional commit message"
# Only someone with push access to this repo (you) can run this successfully.
set -e
cd "$(dirname "$0")"

# Regenerate data.js from the canonical data.json
python3 - <<'PY'
import json
D = json.load(open('data.json'))
with open('data.js', 'w') as f:
    f.write('window.ROSTERMANIA_DATA = ')
    json.dump(D, f, ensure_ascii=False, separators=(',', ':'))
    f.write(';\n')
print('data.js regenerated from data.json')
PY

git add data.json data.js
if git diff --cached --quiet; then
    echo "No data changes to publish."
    exit 0
fi
git commit -m "${1:-Update roster data}"
git push origin main
echo "Pushed. GitHub Pages rebuilds in ~30 seconds:"
echo "https://stuart1204.github.io/Call-of-Duty-Esports-Hub/"
