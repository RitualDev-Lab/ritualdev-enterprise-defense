#!/usr/bin/env bash
# Smoke-runs the composite Action's audit step logic against a fixture:
# a clean file must pass the gate, a planted AWS key must fail it and
# still produce SARIF/HTML + a gate-status line. This guards the exact
# regressions fixed in 2026-12 (bash -e abort, wrong target path).
set -u
cd "$(dirname "$0")/../.."

run_gate() {
  local dir="$1" expect="$2"
  export GITHUB_WORKSPACE="$dir"
  export GITHUB_OUTPUT="$(mktemp)"
  FAIL_FLAG="--fail-on HIGH"
  set +e
  npx --yes @ritualdev-lab/web-sec-auditor audit "$GITHUB_WORKSPACE" \
    --sarif "$dir/results.sarif" --html "$dir/report.html" $FAIL_FLAG --diff >/dev/null 2>&1
  local code=$?
  set -e 2>/dev/null || true
  if [ "$code" -eq 0 ]; then status="passed"; else status="failed"; fi
  echo "gate-status=$status" >> "$GITHUB_OUTPUT"
  grep -q "gate-status=$expect" "$GITHUB_OUTPUT" || { echo "FAIL: expected gate-status=$expect for $dir"; exit 1; }
  [ -s "$dir/results.sarif" ] || { echo "FAIL: no SARIF produced for $dir"; exit 1; }
  [ -s "$dir/report.html" ] || { echo "FAIL: no HTML report produced for $dir"; exit 1; }
  echo "OK: $dir → gate $status (as expected)"
}

CLEAN="$(mktemp -d)"; echo 'export const ok = 1;' > "$CLEAN/clean.js"
DIRTY="$(mktemp -d)"; echo 'const k = "AKIA1234567890ABCDEF";' > "$DIRTY/leak.js"

run_gate "$CLEAN" "passed"
run_gate "$DIRTY" "failed"
echo "smoke: all good"
