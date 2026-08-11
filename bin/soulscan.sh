#!/bin/bash
source "$(dirname "$0")/resolve-target.sh"
T=$(resolve_target)
echo "── SoulScan: $T ──"
echo
cd "$T" || exit 1
if command -v clawsouls >/dev/null 2>&1; then
  clawsouls soulscan
else
  npx -y clawsouls soulscan
fi
CODE=$?
echo
[ $CODE -eq 0 ] && echo "결과: 이상 없음 (exit 0)" || echo "결과: 경고/변조 감지 (exit $CODE) — 위 리포트를 확인하세요."
echo "닫으려면 아무 키나 누르세요."
read -n 1 -s
