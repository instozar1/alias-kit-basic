#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
failures=0

check() {
  local label="$1"
  shift
  if "$@"; then
    printf 'ok: %s\n' "$label"
  else
    printf 'not ok: %s\n' "$label" >&2
    failures=$((failures + 1))
  fi
}

check "bash syntax" bash -n "${repo_dir}/.bash_aliases"
check "install syntax" bash -n "${repo_dir}/install.sh"
check "inventory json" python3 - "${repo_dir}/config/aliases.yml" <<'PY'
import json
import sys
from pathlib import Path

data = json.loads(Path(sys.argv[1]).read_text(encoding='utf-8'))
assert data['version'] == 1
assert isinstance(data['groups'], dict)
for group, entries in data['groups'].items():
    assert isinstance(group, str) and group
    assert isinstance(entries, list) and entries
    for entry in entries:
        assert isinstance(entry, str) and '=' in entry
PY

tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT
check "dry run" bash "${repo_dir}/install.sh" --dry-run --target "$tmp_dir"
check "install" bash "${repo_dir}/install.sh" --target "$tmp_dir"
check "installed file" test -f "${tmp_dir}/.bash_aliases"
check "idempotent" bash "${repo_dir}/install.sh" --target "$tmp_dir"

if [[ "$failures" -ne 0 ]]; then
  printf '%d check(s) failed\n' "$failures" >&2
  exit 1
fi

printf 'all checks passed\n'
