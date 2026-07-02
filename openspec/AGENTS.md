# OpenSpec Agent Rules

本目录遵循 OpenSpec 变更管理规则。

## 目录角色

- `specs/`：当前已经接受的能力规格。
- `changes/<change-name>/`：正在设计或实施的变更。
- `changes/archive/`：已完成并归档的变更。

## 单次变更标准结构

```text
changes/<change-name>/
├── proposal.md
├── design.md
├── tasks.md
├── plan.md
└── specs/
    └── <capability>/
        └── spec.md
```

## 写作规则

- `proposal.md` 写为什么做、做什么、不做什么。
- `design.md` 写如何做、方案权衡、风险和回滚。
- `tasks.md` 写可勾选任务。
- `plan.md` 写可执行步骤、命令和验证。
- `specs/**/spec.md` 写未来完成后的能力规格，不写临时计划。

## 禁止事项

- 禁止把同一 change 的文件散落到 `docs/` 或仓库根目录。
- 禁止在没有用户确认的情况下提升长期架构决策到 `spec/design.md`。
- 禁止归档未验证或未完成的变更。
