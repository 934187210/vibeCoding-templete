#!/usr/bin/env sh
set -eu

archive_ready=false

if [ "${1:-}" = "--archive-ready" ]; then
  archive_ready=true
  shift
fi

change_dir="${1:-}"

if [ -z "$change_dir" ]; then
  echo "usage: scripts/validate-change.sh [--archive-ready] openspec/changes/<change-name>" >&2
  exit 2
fi

fail() {
  echo "validate-change: $1" >&2
  exit 1
}

[ -d "$change_dir" ] || fail "missing change directory: $change_dir"

for file in proposal.md design.md tasks.md plan.md; do
  [ -s "$change_dir/$file" ] || fail "missing or empty $change_dir/$file"
done

[ -d "$change_dir/specs" ] || fail "missing specs directory: $change_dir/specs"

spec_count=$(find "$change_dir/specs" -name spec.md -type f | wc -l | tr -d ' ')
[ "$spec_count" -gt 0 ] || fail "missing specs/**/spec.md"

grep -Eq 'AC-?[0-9]+' "$change_dir/proposal.md" || fail "proposal.md has no AC markers"
grep -Eq '模块|Module' "$change_dir/plan.md" || fail "plan.md has no module closure section"
grep -Eq '证据指针|Proof Pointer|Proof pointer' "$change_dir/plan.md" || fail "plan.md has no proof pointer wording"

if [ "$archive_ready" = true ]; then
  if grep -Eq '^- \[ \] AC-?[0-9]+' "$change_dir/proposal.md"; then
    fail "proposal.md still has unchecked AC items"
  fi

  if grep -Eq '^- \[ \] ' "$change_dir/tasks.md"; then
    fail "tasks.md still has unchecked tasks"
  fi

  if grep -Eq '待验|<路径或命令>|<verification|<expected|TODO|TBD' "$change_dir/plan.md"; then
    fail "plan.md still contains unresolved validation placeholders"
  fi

  echo "archive-ready checks passed"
else
  echo "change structure checks passed"
fi
