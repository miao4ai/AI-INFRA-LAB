# distributed-system-lab

> **From Lamport clocks to disaggregated LLM serving.**

分布式 AI 推理后端 = **经典分布式系统**（RPC、复制、共识、分片、故障处理）
\+ **AI 特有的分布式问题**（集合通信、模型并行、KV cache 路由、prefill/decode 分离）。

这个 lab 分两半：前半用 Rust 手写经典分布式系统（MIT 6.5840 的路线），
后半把这些能力用到 LLM 推理上，最终产出 **InferMesh**。

---

## Structure

```
distributed-system-lab
│
│  ── Part A：经典分布式系统（Rust 实现）──
├── 00_foundations           故障模型、CAP/PACELC、一致性模型、DDIA 精读
├── 01_rpc                   RPC、序列化、超时/重试/幂等、deadline 传播
├── 02_time_clocks           物理时钟、Lamport、向量时钟、HLC
├── 03_replication           主备、链式复制、quorum
├── 04_raft                  ★ 手写 Raft：选主、日志复制、持久化、快照
├── 05_sharded_kv            ★ Raft 之上的分片 KV、一致性哈希、迁移
├── 06_membership            心跳、SWIM/gossip、租约、etcd 实践
├── 07_load_balancing        P2C、least-loaded、一致性哈希路由、尾延迟
│
│  ── Part B：分布式 AI 推理 ──
├── 08_collective_comm       MPI / NCCL：allreduce、allgather、ring/tree 算法
├── 09_model_parallelism     TP / PP / EP（MoE）/ 序列并行，通信量估算
├── 10_inference_serving     ★ vLLM / SGLang 内部：continuous batching、PagedAttention、prefix cache
├── 11_disaggregated_serving ★ prefill/decode 分离、KV cache 传输、KV-aware 路由、autoscaling
├── 12_testing_observability 确定性模拟、chaos、Jepsen 思想、OpenTelemetry、SLO
└── 13_capstone              InferMesh：多节点推理集群
```

## 学习路线（约 18 周，可与 rust-lab 重叠）

前置：rust-lab 完成到 **06_async_tokio** 再开始 Part A 的编码部分（00、02 的阅读可以提前）。

| 周 | 模块 | 关键产出 |
| -- | ---- | -------- |
| 1  | 00_foundations | DDIA 第 5、8、9 章笔记；画出你理解的一致性模型层级图 |
| 2  | 01_rpc + 02_time_clocks | tonic RPC 框架 + 可注入延迟/丢包的网络层；向量时钟实现 |
| 3  | 03_replication | 主备 KV（primary-backup），手动 kill 主节点验证切换 |
| 4–6 | 04_raft | **重点**。通过自己写的分区 / 丢包 / 重启测试，跑 1000 次不挂 |
| 7–8 | 05_sharded_kv | 多 Raft group 分片 KV + 在线迁移（TinyKV 升级版） |
| 9  | 06_membership + 07_load_balancing | SWIM 故障检测；P2C vs round-robin 的尾延迟对比实验 |
| 10 | 08_collective_comm | Pi 集群上 MPI 手写 ring-allreduce，和 MPI_Allreduce 对比 |
| 11 | 09_model_parallelism | torch.distributed 手写 TP 的 MLP（column/row parallel），算清每层通信量 |
| 12–13 | 10_inference_serving | 读 vLLM / SGLang 调度器源码；跑 benchmark 理解 TTFT / TPOT / 吞吐 |
| 14–15 | 11_disaggregated_serving | 在 TinyGateway 上实现 prefix-cache-aware 路由 + P/D 分离原型 |
| 16 | 12_testing_observability | 给 Raft/KV 加确定性模拟测试；给网关加 tracing + 指标面板 |
| 17–18 | 13_capstone | InferMesh v0.1 |

> Raft（04）和推理调度（10/11）是两个最难也最值钱的部分，预留足够时间。

## 硬件怎么用

| 资源 | 用途 |
| ---- | ---- |
| MacBook（Apple Silicon） | Part A 全部（多进程模拟多节点）；小模型 CPU/Metal 推理 |
| Raspberry Pi 集群（PiHPC-Lab） | 真实网络下的 Raft / gossip / MPI 实验 |
| Jetson Orin Nano | 单 GPU 推理 worker、边缘节点 |
| 按小时租的多卡云 GPU（2–8 卡） | 09/10/11 中必须多 GPU 的实验：TP、NCCL、vLLM 多卡、P/D 分离。先在本地用 gloo/CPU 调通再租卡，省钱 |

## 语言选择

- **Rust**：01–07 的所有实现、11 的路由/调度、13 的控制面
- **Python**：08–10 的 torch.distributed / vLLM / SGLang 实验（推理生态的前端语言）
- **C++ / MPI**：08 在 Pi 集群上的集合通信

## 核心资料

- *Designing Data-Intensive Applications*（DDIA）— 全程参考书
- **MIT 6.5840 Distributed Systems**（课程视频 + labs 的题目设计）— Part A 的主线
- Raft 论文 *In Search of an Understandable Consensus Algorithm*（extended version）+ Raft 博士论文第 4、6 章
- 论文清单（Part B）：
  - Megatron-LM（张量并行）、GPipe（流水线并行）
  - Orca（iteration-level scheduling）、vLLM / PagedAttention
  - SGLang / RadixAttention（prefix cache）
  - Sarathi-Serve（chunked prefill）
  - DistServe、Splitwise（prefill/decode 分离）
  - Mooncake（KV cache 为中心的分离式架构）
  - Llumnix（请求迁移 / 跨实例调度）
- 系统源码：vLLM、SGLang（含 Rust router）、NVIDIA Dynamo、llm-d、TGI

## 目标能力清单（学完应该能回答）

- 为什么 Raft 需要 term？为什么 leader 不能提交旧 term 的日志？
- 一个 70B 模型在 8 卡上跑 TP=8，每个 token 每层要做几次 allreduce、多少字节？
- continuous batching 为什么比 static batching 吞吐高？代价是什么？
- prefix cache 命中率怎么影响路由策略？KV-aware 路由和负载均衡怎么权衡？
- 什么场景下 P/D 分离反而更差？
- 推理集群的 SLO（TTFT p99、TPOT p99）该怎么定义、怎么监控、怎么 autoscale？
