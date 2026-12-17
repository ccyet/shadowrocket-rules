#!/usr/bin/env bash
# 按 sources.txt 拉取上游规则到 rules/upstream/。
# 某个源下载失败、内容为空或疑似网页时，保留旧文件不覆盖。
set -u
cd "$(dirname "$0")/.."
mkdir -p rules/upstream
fail=0
while read -r name url; do
  [[ -z "${name:-}" || "$name" == \#* ]] && continue
  tmp="$(mktemp)"
  if curl -fsSL --retry 3 --max-time 60 "$url" -o "$tmp" \
     && [[ -s "$tmp" ]] && ! grep -qi '<html' "$tmp"; then
    # 统一换行符，去掉行尾空白
    sed -e 's/\r$//' -e 's/[[:space:]]*$//' "$tmp" > "rules/upstream/$name"
    echo "OK   $name ($(grep -cv '^\s*\(#\|$\)' "rules/upstream/$name") rules)"
  else
    echo "FAIL $name <- $url (kept previous copy)"
    fail=1
  fi
  rm -f "$tmp"
done < sources.txt
exit 0
