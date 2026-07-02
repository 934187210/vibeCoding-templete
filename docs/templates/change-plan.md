# Implementation Plan: <change-name>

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
- Frontend AI workflow：
  - 前端任务类型：
  - 视觉来源：
  - 设计系统 / 组件库：
  - token / theme 来源：
  - 组件状态：
  - 浏览器验证视口：
- 前端还原度：
  - taste skill routing：
  - 主 skill：
  - 可选 skill / 降级路径：
  - 视觉来源：
  - 复用 token / 组件：
  - 新增 token 例外：
- 工程结构：
  - 前端边界：
  - 后端边界：
  - 禁止混入：
- 验证预算：
  - 最小验证：
  - 扩大验证触发条件：
  - 不运行无关测试的理由：

## 执行步骤

### Task 1: <task-name>

- AC 覆盖: AC-1, AC-2
- 证据指针类型: 代码 / 测试 / 截图 / 手工
- 验证命令: `<verification-command>`
- 期望结果: `<expected-result>`

- [ ] Step 1: 说明具体动作。

Command:

```bash
<command>
```

Expected:

```text
<expected-output>
```

- [ ] Step 2: 说明具体动作。

### Task N: <task-name>

- AC 覆盖: AC-3
- 证据指针类型: 代码 / 测试 / 截图 / 手工
- 验证命令: `<verification-command>`
- 期望结果: `<expected-result>`

- [ ] Step 1: 说明具体动作。

## 验证

```bash
<verification-command>
```

期望结果：

```text
<expected-result>
```

## AC 覆盖表

| AC | 任务 | 证据指针类型 | 验证命令 | 期望 |
| --- | --- | --- | --- | --- |
| AC-1 | Task 2, Task 3 | 测试 / 代码 | `pnpm test foo` | 6 passed |
| AC-2 | Task 4 | 截图 | `screenshots/x.png` | 文件存在 |

## 失败排查

| 现象 | 可能原因 | 排查命令 | 下一步 |
| --- | --- | --- | --- |
|  |  |  |  |

## 回滚

说明如何撤销本计划产生的变更。
