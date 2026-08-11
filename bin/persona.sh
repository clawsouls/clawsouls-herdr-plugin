#!/bin/bash
source "$(dirname "$0")/resolve-target.sh"
T=$(resolve_target)
echo "── Who is this agent? ─────────────────────────"
echo "workspace: $T"
echo
FOUND=""
for f in SOUL.md IDENTITY.md AGENTS.md MEMORY.md USER.md HEARTBEAT.md STYLE.md; do
  if [ -f "$T/$f" ]; then
    FOUND=1
    printf "  %-13s %6s lines   modified %s\n" "$f" "$(wc -l < "$T/$f" | tr -d ' ')" "$(date -r "$T/$f" '+%Y-%m-%d %H:%M' 2>/dev/null)"
  fi
done
if [ -z "$FOUND" ]; then
  echo "  이 워크스페이스에는 페르소나 파일이 없습니다."
  echo
  echo "  설치:  npx clawsouls install clawsouls/<soul-name>"
  echo "  탐색:  https://clawsouls.ai/souls"
else
  echo
  if [ -f "$T/IDENTITY.md" ]; then
    echo "── IDENTITY ──"
    head -12 "$T/IDENTITY.md" | sed 's/^/  /'
  elif [ -f "$T/SOUL.md" ]; then
    echo "── SOUL (첫 부분) ──"
    head -12 "$T/SOUL.md" | sed 's/^/  /'
  fi
fi
echo
echo "닫으려면 아무 키나 누르세요."
read -n 1 -s
