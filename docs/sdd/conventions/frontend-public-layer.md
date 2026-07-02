# 前端公共层（Frontend Public Layer）

本文档定义前端项目必须包含的公共层：API 客户端、Notification、UI primitives。这些是前后端约定的承接面，业务项目必须采用。

## 1. 目录结构

```text
src/lib/
├── api/
│   ├── client.ts          # fetch 封装，自动解 envelope、抛 ApiError
│   ├── types.ts           # ApiResponse<T>、ApiError 类型
│   └── errors.ts          # ApiError 类 + 错误码映射
├── notification/
│   └── toast.ts           # 200/4xx/5xx → 成功/警告/错误 toast
├── state/
│   └── query.ts           # 推荐 react-query / swr 适配
└── ui/
    ├── EmptyState.tsx
    ├── ErrorBoundary.tsx
    └── LoadingState.tsx
```

## 2. 类型定义

```typescript
// types.ts
export interface ApiResponse<T> {
  data: T | null;
  error: ApiErrorPayload | null;
  meta: { requestId: string; timestamp: string };
}

export interface ApiErrorPayload {
  type: string;
  title: string;
  status: number;
  code: string;
  detail: string;
  instance: string;
  validationErrors?: Array<{ field: string; code: string; message: string }>;
}
```

## 3. fetch 客户端

```typescript
// client.ts
export async function apiCall<T>(
  input: RequestInfo,
  init?: RequestInit & { silent?: boolean }
): Promise<T> {
  const res = await fetch(input, init);
  const envelope = await res.json() as ApiResponse<T>;

  if (envelope.error) {
    toast.error(envelope.error.detail ?? envelope.error.title);
    throw new ApiError(envelope.error);
  }

  if (!init?.silent) {
    toast.success(/* extract from meta or default */);
  }
  return envelope.data!;
}
```

## 4. Notification 规范

| HTTP 状态 | toast 类型 | 自动上报 |
| --- | --- | --- |
| 2xx | success | 否（按调用方 `silent: true` 抑制） |
| 4xx | warning，含业务 code | 否 |
| 5xx | error，含 requestId | 是 |
| 网络失败 | offline / timeout → 重试 | 是 |

```typescript
// toast.ts
export const toast = {
  success: (msg: string) => {/* */},
  warning: (msg: string, code?: string) => {/* */},
  error: (msg: string, requestId?: string) => {/* 上报 */},
};
```

## 5. UI primitives

每个复用组件必须实现：

- `<EmptyState />`：空态，含图标、文案、CTA
- `<ErrorBoundary />`：错误边界，含 fallback UI
- `<LoadingState />`：loading 骨架或 spinner

## 6. 表单错误处理

- 表单内联错误：字段下方红字，不用 toast
- 提交失败：warning toast 提示整体错误
- 字段级错误：从 envelope.error.validationErrors 映射

## 7. 校验清单

- [ ] apiCall 是唯一的 fetch 入口
- [ ] 所有列表请求走 pageInfo 分页
- [ ] 业务页面有 EmptyState / LoadingState / ErrorBoundary
- [ ] 表单字段级错误来自 envelope.validationErrors
- [ ] 5xx 错误自动上报并附 requestId