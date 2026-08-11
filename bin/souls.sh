#!/bin/bash
echo "── Installed souls ──"
echo
if command -v clawsouls >/dev/null 2>&1; then
  clawsouls list
else
  npx -y clawsouls list
fi
echo
echo "  설치:  npx clawsouls install <owner/name>"
echo "  적용:  npx clawsouls use <owner/name>"
echo "  복원:  npx clawsouls restore"
echo "  탐색:  https://clawsouls.ai/souls"
echo
echo "닫으려면 아무 키나 누르세요."
read -n 1 -s
