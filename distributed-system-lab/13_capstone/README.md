# 13_capstone — Capstone：InferMesh v0.1

## 知识点

把前面所有东西合成一个系统：

```
client ──HTTP/SSE──▶ Gateway（Rust, axum）
                       │  KV-aware + P2C 路由、限流、tracing
                       ▼
                 Control plane（Rust, Raft/etcd）
                       │  成员管理、模型放置、autoscaling 决策
                       ▼
     Workers：Jetson / 云 GPU / Mac  ──gRPC stream──▶ Gateway
     （vLLM / SGLang / TinyBatcher）
```

## 练习

1. 至少 3 个异构 worker（Jetson + Mac + 云 GPU）注册到控制面
2. Gateway 支持 OpenAI 兼容 API、流式、KV-aware 路由、worker 故障自动摘除
3. 压测报告：吞吐、TTFT/TPOT p99、故障注入下的可用性
4. 写一篇技术博客 + 架构图，代码放到 /InferMesh

## 完成标准

一个能 demo、有 benchmark、有故障演练的系统 —— 这就是简历上最硬的项目。

## 资料

前面所有模块
