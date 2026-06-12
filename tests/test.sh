#!/bin/sh

set -eu

# Pin to the C locale so man emits English headings regardless of the host
# locale. Tests that need a specific locale pass -L explicitly.
export LC_ALL=C

project_dir=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
manglow="${project_dir}/manglow"

fail() {
  printf 'not ok - %s\n' "$1" >&2
  exit 1
}

assert_contains() {
  haystack=$1
  needle=$2
  label=$3

  case $haystack in
    *"$needle"*) printf 'ok - %s\n' "$label" ;;
    *) fail "$label" ;;
  esac
}

output=$("$manglow" --version)
assert_contains "$output" 'manglow 0.2.0' 'version'

output=$("$manglow" --help)
assert_contains "$output" 'manglow -L ja psql' 'help'

output=$("$manglow" --markdown 5 passwd)
assert_contains "$output" '# PASSWD' 'section lookup'
assert_contains "$output" '## DESCRIPTION' 'markdown conversion'
case $output in
  *'<span id='*) fail 'anchor cleanup' ;;
  *) printf 'ok - anchor cleanup\n' ;;
esac

output=$("$manglow" --related 5 passwd)
assert_contains "$output" 'shadow(5)' 'related pages'
assert_contains "$output" 'crypt(3)' 'related page sections'

if man -L ja -w psql >/dev/null 2>&1; then
  output=$("$manglow" --markdown -L ja psql)
  assert_contains "$output" '# PSQL' 'locale lookup'
  assert_contains "$output" 'PostgreSQL' 'Japanese man conversion'
fi

set +e
output=$("$manglow" --markdown definitely-no-such-page 2>&1)
rc=$?
set -e
[ "$rc" -ne 0 ] || fail 'missing page status'
assert_contains "$output" 'No manual entry for definitely-no-such-page' \
  'man fallback'

mockbin=$(mktemp -d "${TMPDIR:-/tmp}/manglow-test.XXXXXX")
trap 'rm -rf "$mockbin"' EXIT HUP INT TERM

cat >"$mockbin/glow" <<'EOF'
#!/bin/sh
for arg do
  page=$arg
done
sed -n '1,12p' "$page" >>"${MANGLOW_TEST_DIR}/glow.log"
exit 0
EOF

cat >"$mockbin/fzf" <<'EOF'
#!/bin/sh
count_file="${MANGLOW_TEST_DIR}/fzf.count"
count=0
if [ -f "$count_file" ]; then
  count=$(cat "$count_file")
fi
count=$((count + 1))
printf '%s\n' "$count" >"$count_file"

case ${FZF_TEST_MODE:-related}:$count in
  related:1) awk -F '\t' '$1 == "open" { print; exit }' ;;
  search:1) awk -F '\t' '$1 == "search" { print; exit }' ;;
  search:2) printf 'shadow (5) - shadowed password file\n' ;;
  *) awk -F '\t' '$1 == "quit" { print; exit }' ;;
esac
EOF

chmod +x "$mockbin/glow" "$mockbin/fzf"
MANGLOW_TEST_DIR="$mockbin" PATH="$mockbin:$PATH" \
  "$manglow" --browse --no-pager 5 passwd
output=$(cat "$mockbin/glow.log")
assert_contains "$output" '# PASSWD' 'browse initial page'
assert_contains "$output" 'CRYPT' 'browse related page'

rm -f "$mockbin/fzf.count" "$mockbin/glow.log"
FZF_TEST_MODE=search MANGLOW_TEST_DIR="$mockbin" PATH="$mockbin:$PATH" \
  "$manglow" --browse --no-pager 5 passwd
output=$(cat "$mockbin/glow.log")
assert_contains "$output" 'SHADOW' 'apropos search'

printf 'all tests passed\n'
