# 08_grpc — gRPC 与服务间通信

## 知识点

- protobuf / prost、tonic 代码生成（build.rs）
- unary / server-streaming / bidi-streaming
- deadline、metadata、拦截器
- 为什么推理系统里 router ↔ worker 常用 gRPC（TGI 就是这样）

## 练习

1. 定义 `inference.proto`：`Generate(Request) returns (stream Token)`
2. worker：收到请求后流式返回 token；router：把 HTTP SSE 请求转成 gRPC stream
3. 多 worker + 健康检查 RPC

## 完成标准

HTTP → router → gRPC → worker → 流式回到 HTTP 客户端，全链路打通。

## 资料

tonic examples；TGI 的 proto/ 目录
