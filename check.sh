#!/usr/bin/env bash
# Completion check for 04-drive-development-from-specs.
# Exit 0 = the "You're done when" criterion is satisfied.
# Also the publish gate: bin/verify.sh runs this; bin/publish.sh refuses to
# ship a repo whose check has not passed.
set -uo pipefail
cd "$(dirname "$0")"

pass=0; fail=0
ok()  { printf '  \033[32mPASS\033[0m  %s\n' "$1"; pass=$((pass+1)); }
bad() { printf '  \033[31mFAIL\033[0m  %s\n' "$1"; fail=$((fail+1)); }

echo "Checking 04-drive-development-from-specs"

# --- contract checks (present in every lesson repo) ------------------------
for f in README.md BREAK-THIS.md AGENTS.md; do
  if [[ -f $f ]]; then ok "$f present"; else bad "$f missing"; fi
done

if grep -q "You're done when" README.md 2>/dev/null; then
  ok "README states a completion criterion"
else
  bad "README missing \"You're done when\" section"
fi

if grep -rql "AUTHOR:" README.md BREAK-THIS.md 2>/dev/null; then
  bad "unfilled AUTHOR placeholders remain"
else
  ok "no unfilled author placeholders"
fi

if grep -q "{{" README.md 2>/dev/null; then
  bad "unsubstituted template tokens remain in README"
else
  ok "no unsubstituted template tokens"
fi

# --- lesson checks ---------------------------------------------------------
if python spec_tests.py >/dev/null 2>&1; then
  ok "implementation passes the spec conformance suite"
else
  bad "implementation does not pass spec_tests.py"
fi

if ! grep -q "NotImplementedError" implementation.py; then
  ok "implementation replaced the starter stub"
else
  bad "implementation still contains the starter stub"
fi

echo
printf 'Result: %d passed, %d failed\n' "$pass" "$fail"
[[ $fail -eq 0 ]]
