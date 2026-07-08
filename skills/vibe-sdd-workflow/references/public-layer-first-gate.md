# 公共层优先门禁

目标：防止 request/response、notification、API client、组件和状态处理各写各的。

## 后端公共层

开发业务接口前，先判断是否需要：

- request 入参规范。
- response 返回规范。
- error code / error response 规范。
- REST API 命名和状态码约定。
- 分页、排序、过滤约定。
- 鉴权 / session 公共方法。
- 日志公共方法。
- 参数校验公共方法。
- service / repository / client 抽象。

如果同一模式会被多个接口使用，先做公共层，再写业务接口。

## 前端公共层

开发页面前，先判断是否需要：

- API client。
- response 统一处理。
- notification 通知组件。
- loading 状态组件。
- empty 空状态组件。
- error 错误状态组件。
- 表单组件。
- 表格组件。
- 弹窗组件。
- 布局组件。
- design tokens / CSS 变量。

如果同一模式会被多个页面使用，先做公共层，再写具体页面。

## 切片顺序

优先顺序：

1. 契约切片：request / response / error / shared types。
2. 公共层切片：API client、response handler、notification、组件基础。
3. 业务切片：一个最小可用端到端流程。
4. 完善切片：状态、边界、测试、截图。

## 阻断规则

- 禁止一个接口一种 response 格式。
- 禁止一个页面一种 notification。
- 禁止一个表单一种校验方式。
- 禁止多个模块重复实现同一个 API client 或错误处理逻辑。
- 禁止在公共层未识别时直接堆业务代码。

## 最终回复要求

最终回复必须说明：

- 本次创建了哪些公共层。
- 本次复用了哪些公共层。
- 哪些公共层本次没有做，原因是什么。
