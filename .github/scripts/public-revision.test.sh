#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/public-revision.sh"
expected=0123456789abcdef0123456789abcdef01234567
other=ffffffffffffffffffffffffffffffffffffffff
curl() {
  if [[ "$MOCK_STATUS" != 0 ]]; then return "$MOCK_STATUS"; fi
  printf '%s' "$MOCK_BODY"
}
check() {
  local wanted="$1" body="$2" status="$3" input="${4:-$expected}" result=0
  MOCK_STATUS="$status" MOCK_BODY="$body" public_revision_matches "$input" || result=$?
  if [[ "$wanted" == pass ]]; then test "$result" = 0; else test "$result" != 0; fi
}
check pass "$expected" 0
check pass "$expected"$'\n' 0
check fail "$other" 0
check fail "" 0
check fail "<html>not published</html>" 0
check fail "$expected extra" 0
check fail "$expected" 22
check fail "$expected" 28
check fail "$expected" 0 "not-a-sha"
echo "PASS live revision gate: 9/9 controls"
