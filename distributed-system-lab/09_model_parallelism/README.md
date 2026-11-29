# 09_model_parallelism — 模型并行

## 知识点

- 数据并行 vs 张量并行（TP）vs 流水线并行（PP）vs 专家并行（EP）vs 序列/上下文并行
- Megatron 的 column-parallel / row-parallel Linear，每个 Transformer 层的 2 次 allreduce
- PP 的 bubble、micro-batch
- MoE 的 all-to-all 与负载均衡
- 推理场景怎么选并行策略：显存、延迟、带宽的权衡

## 练习

1. torch.distributed 手写 TP 的 Transformer MLP + Attention（2 进程 CPU 也能跑通）
2. 写一个计算器：输入模型参数（层数、hidden、heads、TP/PP 度），输出每 token 的显存、通信量
3.（云 GPU）vLLM 跑同一模型 TP=1/2/4，记录延迟与吞吐

## 完成标准

能手算出 Llama-70B 在 TP=8 下每 token 的通信字节数。

## 资料

Megatron-LM 论文；GPipe；DeepSeek-V3 技术报告（EP 部分）
