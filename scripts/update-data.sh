#!/usr/bin/env bash
# 피클 앱의 고볼락 관제 데이터를 data.json 으로 내려받아 커밋·푸시합니다.
# 사용: bash scripts/update-data.sh   (워크스페이스 루트든 어디서든)
set -euo pipefail

cd "$(dirname "$0")/.."
MINI_APP_ID="6c5c0e42-b823-4240-a4aa-5c704e31d6a8"
TMP_DIR="_tmp"
mkdir -p "$TMP_DIR"

mini-app call "$MINI_APP_ID" GET api/load > "$TMP_DIR/load.json"

python3 - <<'PY'
import json, sys
raw = open('_tmp/load.json', encoding='utf-8').read()
try:
    wrapper = json.loads(raw[raw.index('{'):raw.rindex('}') + 1])
    inner = json.loads(wrapper['data']['body'])
except Exception as e:
    sys.exit('데이터 파싱 실패: %s' % e)
json.dump(inner, open('data.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=2)
print('data.json 갱신:', inner.get('updated_at'))
PY

if git diff --quiet -- data.json; then
  echo "변경 없음 · 커밋 생략"
  exit 0
fi

git add data.json
git commit -m "data: $(date '+%Y-%m-%d %H:%M') KST 갱신"
git push
