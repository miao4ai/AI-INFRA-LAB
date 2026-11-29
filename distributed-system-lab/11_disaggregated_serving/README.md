# 11_disaggregated_serving — ★ 分离式与多实例推理

## 知识点

- prefill/decode 分离（P/D disaggregation）：动机与代价
- KV cache 跨节点传输：RDMA、NIXL、Mooncake transfer engine
- KV-aware / prefix-aware 路由：缓存命中 vs 负载均衡的权衡
- 多级 KV cache（HBM → DRAM → SSD → 远端）
- 请求迁移、autoscaling、多模型 / LoRA 调度

## 练习

1. 在 TinyGateway 中实现 prefix-aware 路由（按 token 前缀哈希 + 负载），用模拟 trace 对比命中率与 p99
2. P/D 分离原型：一个 prefill worker 算完把 KV 序列化传给 decode worker（先 TCP，有条件再 RDMA）
3. 阅读 NVIDIA Dynamo / llm-d / SGLang router 的架构，写对比笔记

## 完成标准

一份实验报告：什么负载下 P/D 分离和 KV-aware 路由有收益。

## 资料

DistServe、Splitwise、Mooncake、Llumnix 论文；Dynamo、llm-d 文档
