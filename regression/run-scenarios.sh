#!/usr/bin/env bash
# Runs the validation-summary step extracted from .github/workflows/ci.yml
# against eight scenarios with known expected outcomes.
# Synthetic: these simulate the needs.*.result values GitHub would supply.
# They do not prove GitHub's behaviour; that needs real runs.
set -u
HERE="$(cd "$(dirname "$0")" && pwd)"
pass=0; fail=0
run() {  # name lint unit integration event expected(0=pass,1=fail)
  local name="$1" lint="$2" unit="$3" integ="$4" event="$5" want="$6"
  LINT="$lint" UNIT="$unit" INTEGRATION="$integ" EVENT="$event" \
    bash "$HERE/validation-summary-step.sh" >/dev/null 2>&1
  local got=$?
  local result="PASS"; [ "$got" = "$want" ] || result="FAIL"
  printf '%-4s %-44s expected=%s got=%s\n' "$result" "$name" "$want" "$got"
  if [ "$result" = "PASS" ]; then pass=$((pass+1)); else fail=$((fail+1)); fi
}
run "01 PR, all pass, integration skipped"     success success skipped   pull_request 0
run "02 PR, lint fails"                        failure success skipped   pull_request 1
run "03 PR, unit-tests fails"                  success failure skipped   pull_request 1
run "04 PR, integration fails"                 success success failure   pull_request 1
run "05 push, integration skipped (invalid)"   success success skipped   push         1
run "06 push, all pass"                        success success success   push         0
run "07 PR, integration cancelled"             success success cancelled pull_request 1
run "08 PR, lint skipped (upstream missing)"   skipped success skipped   pull_request 1
echo "passed=$pass failed=$fail"
[ "$fail" = 0 ]
