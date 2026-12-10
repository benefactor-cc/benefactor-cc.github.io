# Sourced by the Pages workflow. Network errors, malformed markers and stale
# markers must never be treated as proof of publication.
public_revision_matches() {
  local expected="$1" actual
  [[ "$expected" =~ ^[0-9a-f]{40}$ ]] || return 1
  actual="$(curl -fsSL --max-time 15 --max-filesize 128 \
    -H 'Cache-Control: no-cache' \
    "https://benefactor.cc/site-source-sha.txt?expected=$expected")" || return 1
  [[ "$actual" =~ ^[0-9a-f]{40}$ && "$actual" == "$expected" ]]
}
