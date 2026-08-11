#!/bin/bash
# 컨텍스트 JSON에서 대상 워크스페이스 디렉토리를 방어적으로 해석한다.
# herdr가 주는 HERDR_PLUGIN_CONTEXT_JSON의 필드명이 버전에 따라 다를 수 있어
# "존재하는 디렉토리 경로 값"을 재귀 탐색으로 찾는다. 실패 시 $HOME.
resolve_target() {
  python3 - <<'PY'
import json, os
ctx = os.environ.get("HERDR_PLUGIN_CONTEXT_JSON", "")
def walk(o):
    if isinstance(o, dict):
        for k in ("cwd", "path", "root", "dir", "worktree", "workspace"):
            v = o.get(k)
            if isinstance(v, str) and os.path.isdir(v):
                return v
        for v in o.values():
            r = walk(v)
            if r: return r
    elif isinstance(o, list):
        for v in o:
            r = walk(v)
            if r: return r
    elif isinstance(o, str) and o.startswith("/") and os.path.isdir(o):
        return o
    return None
try:
    t = walk(json.loads(ctx)) if ctx else None
except Exception:
    t = None
print(t or os.path.expanduser("~"))
PY
}
