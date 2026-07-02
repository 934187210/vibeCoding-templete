# 后端统一响应封装（REST Envelope）

本文档定义后端 API 的统一响应封装。它是前后端约定的公共层，业务项目应直接采用或显式说明偏离理由。

## 1. 三段封装

```typescript
// 成功
{
  "data": { "id": "u_1", "name": "Alice" },
  "error": null,
  "meta": { "requestId": "req_abc123", "timestamp": "2026-07-02T10:00:00Z" }
}

// 失败（data 与 error 互斥）
{
  "data": null,
  "error": {
    "type": "https://errors.example.com/not-found",
    "title": "Not Found",
    "status": 404,
    "code": "USER_NOT_FOUND",
    "detail": "用户 u_1 不存在",
    "instance": "/api/users/u_1",
    "validationErrors": [
      { "field": "email", "code": "INVALID_FORMAT", "message": "邮箱格式错误" }
    ]
  },
  "meta": { "requestId": "req_abc123", "timestamp": "2026-07-02T10:00:00Z" }
}
```

## 2. 硬规则

- `data` 与 `error` **互斥**，任何响应只出现一个。
- `meta.requestId` 必填，用于日志关联。
- HTTP status code 必须与 `error.status` 一致。
- 列表接口 `data` 必须包成 `{ items: [...], pageInfo: {...} }`，不直接返回数组。
- 时间戳统一 ISO 8601 + UTC。
- `error.validationErrors` 用于字段级表单错误，可选，仅在 4000 错误时存在；形状为 `{ field, code, message }[]`。

## 3. 错误码体系

```text
4xxx 客户端错误
  4000 通用参数错误
  4001 鉴权失败
  4003 权限不足
  4004 资源不存在
  4009 限流

5xxx 服务端错误
  5000 通用错误（隐藏实现细节）
  5001 上游失败
  5003 数据库错误

6xxx 业务域错误（按项目扩展）
  6001 用户已存在
  6002 订单已支付

4000 系列错误允许携带 `validationErrors` 用于字段级表单提示。
```

## 4. Express 实现片段

```typescript
import type { Request, Response, NextFunction, RequestHandler } from 'express';
import { randomUUID } from 'node:crypto';

export interface ApiResponse<T> { data: T | null; error: ApiErrorPayload | null; meta: { requestId: string; timestamp: string } }
export interface ApiErrorPayload { type: string; title: string; status: number; code: string; detail: string; instance: string; validationErrors?: Array<{ field: string; code: string; message: string }> }

export class BusinessError extends Error {
  constructor(
    public code: string,
    public status: number,
    public userMessage: string,
    public title?: string,
  ) { super(userMessage); }
}

// withEnvelope(handler)
export function withEnvelope<T>(handler: RequestHandler) {
  return async (req, res, next) => {
    try {
      await handler(req, res, next);
    } catch (err) {
      next(err);
    }
  };
}

// 全局错误处理
export function errorHandler(err: any, req: Request, res: Response, next: NextFunction) {
  const requestId = (req as any).id ?? randomUUID();
  const status = err.status ?? 500;
  const code = err.code ?? (status >= 500 ? 'INTERNAL_ERROR' : 'BAD_REQUEST');

  res.status(status).json({
    data: null,
    error: {
      type: `https://errors.example.com/${code.toLowerCase()}`,
      title: err.title ?? 'Error',
      status,
      code,
      detail: err.message ?? 'Unexpected error',
      instance: req.originalUrl,
    },
    meta: { requestId, timestamp: new Date().toISOString() },
  });
}
```

## 5. NestJS / Fastify / 其他框架适配

本文档以 Express 为示例。其他框架的适配要点：

- 全局异常过滤器统一包装成 envelope。
- 拦截器在响应返回前补 `meta`。
- DTO 校验失败映射为 4000 错误。
- 上游 / 数据库异常统一映射为 500x 错误，**不暴露内部细节**。

## 6. 校验清单

- [ ] 每个 controller 都走 withEnvelope
- [ ] errorHandler 是最末中间件
- [ ] 所有 throw 出去的 error 都带 code
- [ ] 列表接口返回 `{ items, pageInfo }`
- [ ] 业务异常使用 BusinessError
- [ ] meta.requestId 始终存在