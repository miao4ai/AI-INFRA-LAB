# 07_networking — 网络与 HTTP 服务

## 知识点

- tokio TCP、`tokio_util::codec` 自定义帧（length-prefixed）
- axum：路由、extractor、State、中间件（tower）、错误响应
- **SSE / chunked streaming**：LLM 逐 token 输出的标准方式
- tower：timeout、rate limit、load shed、retry
- tracing 日志

## 练习

1. `echo_framed`：length-prefixed TCP 协议的 client/server
2. `openai_mock`：axum 实现 `POST /v1/chat/completions`，`stream: true` 时用 SSE 每 50ms 吐一个假 token
3. 加中间件：请求 id、超时、按 API key 限流

## 完成标准

用官方 openai Python SDK 能直接连上你的 mock 服务并流式打印。

## 资料

Zero To Production in Rust；axum examples
