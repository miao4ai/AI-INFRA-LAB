# 12_testing_observability — 测试与可观测性

## 知识点

- 确定性模拟测试（deterministic simulation）：FoundationDB 的做法，Rust 里的 turmoil / madsim
- chaos engineering、故障注入
- Jepsen 思想：线性一致性检查（Porcupine / Knossos）
- tracing：OpenTelemetry 分布式追踪
- 指标：Prometheus + Grafana，推理专用指标（队列长度、KV 使用率、batch 大小）

## 练习

1. 把 Raft KV 移植到 turmoil/madsim，可用 seed 复现任意 bug
2. 用 Porcupine 风格的检查器验证 KV 的历史是线性一致的
3. 给 TinyGateway + worker 加 OpenTelemetry，在 Grafana 看一条请求的完整链路

## 完成标准

任何失败的测试都能用一个 seed 100% 复现。

## 资料

FoundationDB testing 演讲；Jepsen 博客；turmoil / madsim 文档
