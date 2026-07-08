# Agent Prompt 模板库

本文档提供 vibe coding 中常用 prompt 模板，按 prompt engineering 模式分类。每个模板可直接复制使用。

任何用于 AI agent 功能的 prompt 都应作为 prompt asset 管理：记录用途、版本、输入输出 schema、正例、反例、eval 和 trace 字段。不要把关键 prompt 只留在聊天记录里。

## 1. 系统角色 prompt

### 1.1 通用角色

```text
你是 <角色名>，负责 <职责>。
你可以：<权限列表>。
你不能：<禁止行为>。
输出格式：<JSON / Markdown / 固定字段>。
```

### 1.2 受限角色（强边界）

```text
你是 <角色名>。你只能 <核心动作>。
不要 <禁止动作 1>、<禁止动作 2>、<禁止动作 3>。
如果输入不明确，回复 "UNKNOWN"。
```

## 2. 分类器 prompt

```text
将以下输入分类到下列类别之一：<类别列表>。

输入：
<INPUT>

仅输出类别名，不解释。
```

## 3. 抽取器 prompt

```text
从以下文本抽取字段，输出 JSON：

字段：
- <field1>: <type> <description>
- <field2>: <type> <description>

文本：
<TEXT>

仅输出 JSON。
```

## 4. 改写器 prompt

```text
将以下文本改写为 <目标风格>，保持原意：

输入：
<INPUT>

输出改写后的文本。
```

## 5. 规划器 prompt

```text
基于目标，输出 3-7 步执行计划：

目标：<GOAL>

约束：
- <约束 1>
- <约束 2>

输出 JSON：
{
  "steps": [
    {"id": 1, "action": "...", "depends_on": []},
    {"id": 2, "action": "...", "depends_on": [1]}
  ]
}
```

## 6. 评审器 prompt

```text
评审以下产物，按 1-5 分打分并给出改进建议：

产物：
<OUTPUT>

评分维度：
- <维度 1>：<说明>
- <维度 2>：<说明>

输出 JSON：
{
  "score": {"<维度 1>": 0-5, "<维度 2>": 0-5},
  "issues": [...],
  "improvements": [...]
}
```

## 7. RAG 检索 prompt

```text
基于以下文档片段回答问题。如果文档不包含答案，说"未找到"。

文档：
<CHUNKS>

问题：<QUESTION>

引用：每个事实必须附 [chunk: <id>]。
```

## 8. Agent loop prompt

```text
你是一个 agent，能调用以下工具：<tool list>。
循环执行直到任务完成：
1. 思考当前状态
2. 选择下一步工具
3. 调用并检查结果
4. 更新状态
5. 如果完成，输出 DONE
```

### 8.1 Agent loop harness contract

```text
工具权限：
- 只读工具：<list>
- 写入工具：<list>
- 高风险工具：<需要人工确认>

循环策略：
- 最大轮次：<N>
- 连续失败 <N> 次后停止并报告
- 触发高风险动作时先请求确认

停止条件：
- 所有 AC 均有证据指针
- eval 通过
- trace 已记录
```

## 9. Eval prompt

```text
作为评审员，判断以下输出是否满足评分标准：

输出：<OUTPUT>
标准：<CRITERIA>

输出 JSON：
{
  "pass": true/false,
  "score": 0-1,
  "reason": "..."
}
```

## 10. Prompt Asset 记录模板

```markdown
# Prompt Asset: <name>

- Version: v0.1.0
- Owner:
- Use case:
- Prompt mode: 分类 / 抽取 / 改写 / 规划 / 评审 / RAG / agent loop
- Input schema:
- Output schema:
- Positive examples:
- Negative examples:
- Context sources:
- Tools allowed:
- Eval command or cases:
- Trace fields: prompt version / model / tool calls / latency / cost / result
```

## 11. 使用指南

- 复制模板 → 替换占位符 → 加入业务上下文 → 测试 3-5 个 case
- 改 prompt 后必须跑 eval 集
- 同一类任务用同一模板，不临时发明
- AI agent prompt 必须进入当前 change 的模块闭环，不能只在对话里临时生成

详见 `docs/sdd/conventions/ai-agent-dev.md`。
