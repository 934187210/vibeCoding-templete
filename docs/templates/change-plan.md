# Implementation Plan: <change-name>

> **For agentic workers:** Follow this plan task-by-task. Do not edit outside the listed modules. Do not run `git add`, commit, push, or read `.env` unless the user explicitly authorizes it.

## 目标

一句话说明本计划要交付什么。

## 文件清单

- Create:
- Modify:
- Test:

## 文件职责表

| 文件 | 职责 | 不负责 | 依赖 |
| --- | --- | --- | --- |
|  |  |  |  |

## 质量门禁

- Lane：fast lane / standard lane / strict lane
- Context budget：
  - 必读：
  - 不读：
  - 升级条件：
- 公共层：
  - REST envelope：
  - 前端 API client / notification：
  - Design token：
  - AI agent harness：
- 验证预算：
  - 最小验证：
  - 扩大验证触发条件：
  - 不运行无关测试的理由：

## 模块闭环表

| 模块 | AC 覆盖 | 文件职责 | 验证方式 | 证据指针 | 完成判定 |
| --- | --- | --- | --- | --- | --- |
| A | AC-1 |  |  |  |  |
| B | AC-2 |  |  |  |  |

## Frontend / Figma 模块矩阵（不适用则写 N/A）

| 模块 | 视觉来源 | 组件契约 | 状态矩阵 | token 映射 | 视觉验证 |
| --- | --- | --- | --- | --- | --- |
| A |  |  | default / hover / focus / disabled / loading / empty / error / mobile |  |  |

## AI Agent Harness 矩阵（不适用则写 N/A）

| 模块 | Prompt asset | Context contract | Tool/Harness | Eval | Trace |
| --- | --- | --- | --- | --- | --- |
| A |  |  |  |  |  |

## 执行步骤

### Module A: <module-name>

- AC 覆盖：AC-1
- 文件：`path/to/file`
- 证据指针类型：代码 / 测试 / 截图 / 手工 / trace
- 验证命令：`<verification-command>`
- 期望结果：`<expected-result>`

- [ ] Step A1: 说明具体动作。

Command:

```bash
<command>
```

Expected:

```text
<expected-output>
```

- [ ] Step A2: 运行模块验证并记录证据指针。

### Module B: <module-name>

- AC 覆盖：AC-2
- 文件：`path/to/file`
- 证据指针类型：代码 / 测试 / 截图 / 手工 / trace
- 验证命令：`<verification-command>`
- 期望结果：`<expected-result>`

- [ ] Step B1: 说明具体动作。
- [ ] Step B2: 运行模块验证并记录证据指针。

## Stop Conditions

- 需求、AC 或设计与现实冲突。
- 当前模块需要修改未列入文件。
- 验证命令不可用或连续失败两次。
- 触及数据、权限、部署、生产配置或不可逆操作。

触发后：停止实现，更新 plan 或询问用户。

## AC 覆盖表

| AC | 模块 | 证据指针类型 | 验证命令 | 期望 |
| --- | --- | --- | --- | --- |
| AC-1 | A | 测试 / 代码 | `command` |  |
| AC-2 | B | 截图 / 手工 | `command` |  |

## 失败排查

| 现象 | 可能原因 | 排查命令 | 下一步 |
| --- | --- | --- | --- |
|  |  |  |  |

## Archive-ready 检查

```bash
scripts/validate-change.sh --archive-ready openspec/changes/<change-name>
```

期望结果：

```text
archive-ready checks passed
```

## 回滚

说明如何撤销本计划产生的变更。
