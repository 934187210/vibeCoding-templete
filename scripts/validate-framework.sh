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

validate_handoff() {
  require_file "HANDOFF.md"

  for heading in \
    "# HANDOFF" \
    "## 1. 本次任务" \
    "## 2. 当前项目状态" \
    "## 3. 关键决策与约束" \
    "## 4. 验证证据" \
    "## 5. 未解决问题与风险" \
    "## 6. 下一次 AI 先做" \
    "## 7. 用户待确认"
  do
    grep -Fqx "$heading" HANDOFF.md || fail "HANDOFF.md missing required section: $heading"
  done

  grep -Eq '^- 任务状态：(已完成|部分完成|阻塞)$' HANDOFF.md \
    || fail "HANDOFF.md has invalid or missing task status"
  grep -Eq '^- 完成时间：20[0-9]{2}-[0-9]{2}-[0-9]{2}$' HANDOFF.md \
    || fail "HANDOFF.md has invalid or missing completion date"
  grep -Eq '^- 当前 change：' HANDOFF.md \
    || fail "HANDOFF.md has missing current change"
  grep -Eq '^- 当前 lane：(fast|standard|strict)$' HANDOFF.md \
    || fail "HANDOFF.md has invalid or missing lane"

  if grep -Eq 'TODO:|TBD:|<填写[^>]*>|<待填写[^>]*>|待填写：|待补充：|请填写：' HANDOFF.md; then
    fail "HANDOFF.md still contains template placeholders"
  fi
}

for file in \
  AGENTS.md \
  CLAUDE.md \
  HANDOFF.md \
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

validate_handoff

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
