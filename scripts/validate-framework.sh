#!/usr/bin/env sh
set -eu

allow_product_code=false

if [ "${1:-}" = "--allow-product-code" ]; then
  allow_product_code=true
fi

fail() {
  echo "validate-framework: $1" >&2
  exit 1
}

require_file() {
  [ -s "$1" ] || fail "missing or empty required file: $1"
}

require_dir() {
  [ -d "$1" ] || fail "missing required directory: $1"
}

for file in \
  AGENTS.md \
  CLAUDE.md \
  README.md \
  spec/requirements.md \
  spec/design.md \
  spec/tasks.md \
  spec/devlog.md \
  spec/structure.md \
  docs/sdd/workflow.md \
  docs/sdd/framework-boundaries.md \
  docs/sdd/module-closed-loop.md \
  docs/sdd/quality-gates.md \
  docs/sdd/frontend-ai-workflow.md \
  docs/sdd/harness-engineering.md \
  docs/sdd/prompt-layering.md \
  docs/sdd/conventions/rest-envelope.md \
  docs/sdd/conventions/frontend-public-layer.md \
  docs/sdd/conventions/design-tokens.md \
  docs/sdd/conventions/ai-agent-dev.md \
  docs/templates/change-proposal.md \
  docs/templates/change-design.md \
  docs/templates/change-plan.md \
  docs/templates/change-tasks.md \
  skills/vibe-sdd-workflow/SKILL.md \
  openspec/specs/sdd-framework/spec.md \
  scripts/validate-change.sh
do
  require_file "$file"
done

for dir in docs/sdd docs/templates skills openspec/specs openspec/changes scripts backend frontend prototype; do
  require_dir "$dir"
done

if grep -R "agent-prompt.md" AGENTS.md CLAUDE.md README.md spec/structure.md docs/sdd docs/templates >/dev/null 2>&1; then
  fail "stale reference to agent-prompt.md found outside archive/history docs"
fi

if [ "$allow_product_code" = false ]; then
  for dir in backend frontend prototype; do
    unexpected=$(find "$dir" -type f ! -name ".gitkeep" | head -n 1)
    if [ -n "$unexpected" ]; then
      fail "$dir contains product code while template boundary is active; rerun with --allow-product-code for product repositories"
    fi
  done
fi

echo "framework checks passed"
