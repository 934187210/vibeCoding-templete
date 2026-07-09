# 前端标准门禁

目标：防止页面风格混乱、字体大小不一、边框不一致、组件不可复用。

## 写页面前必须确认

涉及前端页面或组件时，先确认是否已有：

- UI 视图：Figma、截图、线框图、已有页面或用户认可的页面框架。
- 基准字体和字号层级。
- 主题色、对比色、状态色。
- spacing scale：标准 margin / padding / gap。
- 边框、圆角、阴影规则。
- 按钮标准。
- 表单标准。
- 弹窗标准。
- 表格标准。
- 通知框标准。
- tooltip / popover / 气泡提示标准。
- loading / empty / error 状态标准。
- references 文件夹或等价参考区。

## references 文件夹

前端开发前必须存在参考资料夹或等价目录，存放用户认可的标准实现。

建议结构：

```text
references/
└── ui/
    ├── buttons.md
    ├── forms.md
    ├── modals.md
    ├── tables.md
    ├── notifications.md
    ├── tooltips-popovers.md
    └── states.md
```

如果当前项目已有组件库、Storybook、设计系统文档或 Figma 组件库，可把它们记录为 references 的等价来源。

## 阻断规则

- 没有 UI 视图：禁止直接写页面。
- 没有视觉基准：禁止大规模实现页面。
- 页面需要按钮、表单、弹窗、表格、通知框等通用元素，但没有参考实现：先补参考实现。
- 禁止为每个页面写一套独立按钮、表单、通知框或布局风格。
- 禁止随机使用不同字号、圆角、边框、颜色和间距。

## 验证要求

前端完成时至少提供：

- 桌面关键视口验证。
- 移动端关键视口验证。
- 关键状态验证：default、hover/focus、disabled、loading、empty、error，按需覆盖。
- 截图、视觉对比或明确的人工视觉检查结论。
