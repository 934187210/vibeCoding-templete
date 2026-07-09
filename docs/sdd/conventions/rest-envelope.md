# 后端 REST Envelope 规范

本文定义业务项目默认的后端 request / response / error 公共契约。目标是避免一个接口一种返回格式，让前端 API client、notification、loading / empty / error 状态可以统一处理。

本文件是框架模板规范，不绑定具体后端框架。业务项目可按技术栈改写实现，但偏离本契约时必须在 change design 中说明理由。

## 1. Response Envelope

所有 JSON API 默认返回三段式 envelope：

```json
{
  "data": null,
  "error": null,
  "meta": {
    "requestId": "req_...",
    "timestamp": "2026-07-08T12:00:00.000Z"
  }
}
```

规则：

- 成功时 `data` 有值，`error` 为 `null`。
- 失败时 `error` 有值，`data` 为 `null`。
- `meta.requestId` 必须存在，用于排查和前端错误提示。
- `meta.timestamp` 使用 ISO 8601 UTC 字符串。
- 不允许同一个响应同时返回非空 `data` 和非空 `error`。

## 2. 成功响应

单对象：

```json
{
  "data": {
    "id": "user_1",
    "name": "Ada"
  },
  "error": null,
  "meta": {
    "requestId": "req_123",
    "timestamp": "2026-07-08T12:00:00.000Z"
  }
}
```

列表：

```json
{
  "data": {
    "items": [],
    "pageInfo": {
      "page": 1,
      "pageSize": 20,
      "total": 0,
      "hasNextPage": false
    }
  },
  "error": null,
  "meta": {
    "requestId": "req_123",
    "timestamp": "2026-07-08T12:00:00.000Z"
  }
}
```

## 3. Error Payload

失败响应使用统一 error payload：

```json
{
  "data": null,
  "error": {
    "type": "validation_error",
    "title": "Invalid request",
    "status": 400,
    "code": "400_VALIDATION_FAILED",
    "detail": "Email is required.",
    "instance": "/api/users",
    "validationErrors": [
      {
        "field": "email",
        "code": "required",
        "message": "Email is required."
      }
    ]
  },
  "meta": {
    "requestId": "req_123",
    "timestamp": "2026-07-08T12:00:00.000Z"
  }
}
```

## 4. Error Code 分层

| 范围 | 含义 | 示例 |
| --- | --- | --- |
| `400_*` | 请求参数、表单校验、业务输入错误 | `400_VALIDATION_FAILED` |
| `401_*` | 未登录、token 失效 | `401_UNAUTHENTICATED` |
| `403_*` | 无权限、越权访问 | `403_FORBIDDEN` |
| `404_*` | 资源不存在 | `404_NOT_FOUND` |
| `409_*` | 状态冲突、重复提交 | `409_CONFLICT` |
| `500_*` | 服务端内部错误 | `500_INTERNAL_ERROR` |
| `502_*` | 外部依赖失败 | `502_UPSTREAM_ERROR` |
| `503_*` | 服务暂不可用、限流、维护 | `503_UNAVAILABLE` |

## 5. Request 规范

- GET：查询参数必须可序列化，复杂过滤条件应有 schema。
- POST / PUT / PATCH：请求体必须有 DTO/schema。
- DELETE：明确是否幂等，涉及不可逆操作时需要人工确认或二次确认。
- 列表接口统一支持分页约定，默认 `page` / `pageSize`。
- 所有写操作必须明确成功状态和失败错误码。

## 6. 前端契约

前端必须通过统一 API client 解 envelope：

- 成功时返回 `data`。
- 失败时抛出统一 `ApiError`。
- 4xx 映射 warning 或字段错误。
- 5xx 映射 error notification，并展示或记录 `requestId`。

对应前端规范见 `docs/sdd/conventions/frontend-public-layer.md`。

## 7. 校验清单

- [ ] 所有接口返回 envelope。
- [ ] `meta.requestId` 始终存在。
- [ ] `data` 和 `error` 互斥。
- [ ] 所有失败都有稳定 `code`。
- [ ] 列表接口返回 `items` + `pageInfo`。
- [ ] 前端通过统一 API client 消费 envelope。
