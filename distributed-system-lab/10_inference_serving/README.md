# 10_inference_serving — ★ 推理服务内部机制

## 知识点

- LLM 推理两阶段：prefill（compute-bound）vs decode（memory-bound）
- 指标：TTFT、TPOT/ITL、吞吐、goodput、SLO
- continuous batching / iteration-level scheduling
- PagedAttention：KV cache 的分页管理
- prefix caching / RadixAttention
- chunked prefill、speculative decoding、量化（了解）

## 练习

1. 本地跑 vLLM 和 SGLang（小模型），用各自的 benchmark 脚本测 TTFT/TPOT/吞吐随并发变化的曲线
2. 源码精读：vLLM `scheduler` + `block_manager`、SGLang `radix_cache`，各写一篇笔记
3. 回到 rust-lab 的 TinyBatcher，按读到的设计补齐 prefix cache

## 完成标准

能画出 vLLM 一次 step 的完整流程图。

## 资料

Orca、vLLM、SGLang、Sarathi-Serve 论文
