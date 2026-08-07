# 交付前自检 + Pre-flight 清单

本文档汇总所有 change 在宣布完成前必须通过的检查项。它与 docs/sdd/quality-gates.md 配合使用：quality gates 管过程，自检清单管结果。

## 1. 通用清单（每个 change）

- [ ] proposal.md 包含 AC 列表
- [ ] design.md 包含 AC→设计映射表
- [ ] plan.md 每个 Task 有 AC 覆盖 + 证据指针类型 + 验证命令
- [ ] plan.md 包含模块闭环表（模块 / AC / 文件职责 / 验证 / 证据 / 完成判定）
- [ ] tasks.md 全部勾选
- [ ] 所有 AC 有 ≥1 个证据指针
- [ ] 每个证据指针可复现
- [ ] 未验证项已显式标注（理由 + 剩余风险）
- [ ] openspec validate 通过
- [ ] standard / strict lane：`scripts/validate-change.sh --archive-ready <change-dir>` 通过，或未运行原因已说明
- [ ] 验证完成后已更新根目录 `HANDOFF.md`，且 `scripts/validate-framework.sh` 通过

## 2. 前端清单（涉及前端代码时）

- [ ] 任务类型已分类（文案 / 展示型 / 产品型 / Figma / redesign / 交互）
- [ ] 视觉来源已声明（Figma / 截图 / 已有 / 口头）
- [ ] 设计系统 / 组件库已选定（不混用）
- [ ] 复用 token，无写死颜色 / 字号 / 间距
- [ ] 组件至少实现：default / hover / focus / disabled / loading / empty / error / 移动端
- [ ] Figma / 截图实现已记录组件契约、状态矩阵、token 映射和已知偏差
- [ ] 桌面 + 移动关键视口浏览器验证
- [ ] 无 placeholder 当 label
- [ ] 无 div 假截图
- [ ] 与 docs/sdd/conventions/design-tokens.md 一致

## 3. 后端清单（涉及后端代码时）

- [ ] 所有 controller 走 withEnvelope
- [ ] errorHandler 是最末中间件
- [ ] 所有 throw 都带 code
- [ ] 列表接口返回 `{ items, pageInfo }`
- [ ] 业务异常使用 BusinessError
- [ ] meta.requestId 始终存在
- [ ] 与 docs/sdd/conventions/rest-envelope.md 一致

## 4. AI Agent 清单（涉及 AI agent 时）

- [ ] prompt 模式已声明（分类 / 抽取 / 改写 / 规划 / 评审 / RAG）
- [ ] context 三层来源已说明（system / 任务 / 数据）
- [ ] harness 文件清单已写明
- [ ] eval 计划已包含（离线 + 在线）
- [ ] trace 字段已声明（prompt version / model / tool calls / latency / cost / result）
- [ ] 与 docs/sdd/conventions/ai-agent-dev.md 一致

## 5. 展示型页面清单（landing / portfolio / 营销）

- [ ] Design Read 已声明（页面类型 / 受众 / 视觉语言）
- [ ] 三枚拨盘（DESIGN_VARIANCE / MOTION_INTENSITY / VISUAL_DENSITY）已设置
- [ ] 反 AI 默认审美检查通过
- [ ] pre-flight check 通过（hero / 导航 / CTA / 对比度 / 移动端 / 暗色 / 动效 / 文案）
- [ ] 与 docs/sdd/taste-skills.md 一致

## 6. 行为类验证（不通过则不可声明完成）

- [ ] 完成前自检：满足用户原始需求
- [ ] 完成前自检：未改无关文件
- [ ] 完成前自检：devlog.md 必要时已更新
- [ ] 完成前自检：HANDOFF.md 已记录真实状态、证据、风险和下一次入口
- [ ] **仅 framework-template 类 change**：Claude Code / Codex 真实执行一次 fast lane 小任务观察硬约束遵循（业务项目 change 可跳过）

## 7. 归档门禁

归档前必须满足：

- [ ] `proposal.md` 没有未勾选 AC
- [ ] `tasks.md` 没有未勾选任务
- [ ] `plan.md` 包含证据指针
- [ ] 若保留未完成项，已获得用户明确授权并写入风险

推荐命令：

```bash
scripts/validate-change.sh --archive-ready openspec/changes/<change-name>
```

## 8. 失败处理

任何清单项不通过，必须：

1. 标注具体哪一项失败。
2. 写明失败原因（数据不足 / 时间不够 / 外部依赖未就绪 / 规范缺失）。
3. 评估剩余风险。
4. 决定是阻塞完成还是带风险完成（带风险必须在用户明确授权下）。
