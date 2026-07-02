# Design Token 规范

本文档定义前端项目的 design token 纪律，避免字号、间距、颜色、圆角、阴影、动效时长散落。

## 1. Token 三大纪律

1. **不写死视觉值**：所有颜色、字号、间距、圆角、阴影、动效时长必须来自 token。
2. **一个项目只用一套 token**：要么 Tailwind theme、要么 CSS variables、要么 shadcn 默认、要么 Fluent theme。
3. **新增 token 必须有语义名 + 用途说明**。

## 2. 推荐栈

| 场景 | 推荐 |
| --- | --- |
| 现代 SaaS / 工具 | shadcn/ui + Tailwind v4 + Radix |
| 企业后台 | Fluent UI / Carbon / Material |
| 公共部门 | USWDS / GOV.UK Frontend |
| 营销 / 展示 | taste skill + Tailwind + token 纪律 |

## 3. shadcn/ui 落地清单

```text
- [ ] tailwind.config.ts 暴露 semantic tokens（bg-primary / text-foreground 等）
- [ ] components/ui/* 来自 shadcn CLI，不手写
- [ ] 所有色值走 token，不出现 bg-blue-500 / text-[#xxx]
- [ ] 间距走 gap-* + flex/grid，不写死 px
- [ ] 圆角 / 阴影 / 字号 走 token
- [ ] 暗色模式：.dark 覆盖 token 变量，不写 dark:bg-xxx
- [ ] 焦点环：focus-visible:ring-ring，不用 outline
- [ ] 所有图标 size 通过 component CSS，不用 size-N
- [ ] 表单：<Field> + <FieldGroup>，不裸 div
- [ ] z-index：不写，全交给 overlay 组件
```

## 4. 语义 token 命名（参考 shadcn）

```text
bg / text / border / ring / input
primary / secondary / accent / destructive / muted / foreground / background
card / popover / sidebar / chart-1..chart-5
```

## 5. 字号阶梯

```text
xs / sm / base / lg / xl / 2xl / 3xl / 4xl / 5xl / 6xl
```

页面内字号必须来自有限阶梯，不允许每个区块临时写一个新字号。

## 6. 间距 scale

```text
0 / 1 / 2 / 3 / 4 / 5 / 6 / 8 / 10 / 12 / 16 / 20 / 24 / 32 / 40 / 48 / 64
```

间距应来自统一 scale，不允许为了肉眼对齐堆随机 px。

## 7. 暗色模式策略

```css
:root {
  --background: 0 0% 100%;
  --foreground: 222 47% 11%;
}

.dark {
  --background: 222 47% 6%;
  --foreground: 210 40% 98%;
}
```

组件代码引用 `bg-background text-foreground`，不写 `dark:bg-black`。

## 8. 与 quality-gates 的关系

本文档是 `docs/sdd/quality-gates.md` 前端还原度门禁的展开。所有前端 change 都必须复用 token，详见 quality-gates §3。