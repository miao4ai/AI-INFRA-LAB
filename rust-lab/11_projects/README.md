# 11_projects — 项目：TinyKV → TinyGateway → TinyBatcher

## 知识点

见上层 README 的项目表。每个项目一个子目录、一个 crate（或子 workspace），各自有 README 和 benchmark。

## 练习

1. **TinyKV**（第 6 周后）：tokio KV 服务器 + WAL 持久化。后面会在 distributed-system-lab 里加上 Raft 变成分布式 KV
2. **TinyGateway**（第 8 周后）：OpenAI 兼容网关，多后端负载均衡、限流、重试、Prometheus 指标、可接真实 vLLM / Ollama 后端
3. **TinyBatcher**（第 11–12 周）：continuous batching + paged KV block 管理 + 抢占，用 candle 跑 TinyLlama / Qwen-0.5B

## 完成标准

TinyBatcher 在单机上相比"一次一个请求"有可量化的吞吐提升。

## 资料

vLLM 论文（PagedAttention）、Orca 论文（iteration-level scheduling）、TGI router 源码
