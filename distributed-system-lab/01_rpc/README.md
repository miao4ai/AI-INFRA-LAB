# 01_rpc — RPC 与网络抽象

## 知识点

- RPC 语义：at-most-once / at-least-once / exactly-once（及为什么第三个基本是假的）
- 超时、重试、指数退避 + jitter、幂等键
- deadline 传播、取消传播
- 可测试的网络层：把网络抽象成 trait，测试时注入延迟/丢包/乱序/分区

## 练习

1. 基于 tonic 写一个 KV RPC 服务，客户端带重试 + 幂等请求 id，服务端去重
2. 实现 `trait Transport`，并做一个 `SimNetwork`：可配置丢包率、延迟、分区 —— **后面 Raft 的测试全靠它**

## 完成标准

在 30% 丢包下，客户端 Put/Get 结果仍然正确（无重复执行）。

## 资料

MIT 6.5840 Lab 2（KV server）题目；rust-lab/08_grpc
