# rust-lab

> **Rust for AI inference backends — from ownership to a streaming LLM gateway.**

为什么学 Rust：现代推理后端的"控制面 / 数据面"越来越多用 Rust 写——
HuggingFace **TGI** 的 router、**text-embeddings-inference**、**candle**、**mistral.rs**、
SGLang 的 **model gateway / router**、NVIDIA **Dynamo** 的核心运行时，都是 Rust。
GPU kernel 留给 CUDA/C++（见 `cuda-lab`），而 **调度、批处理、路由、网络、流式输出**
这些"把 GPU 喂饱"的部分，正是 Rust 的主场。

这个 lab 的目标不是"学完 Rust 语法"，而是能**独立写出生产级的异步推理服务**。

---

## Structure

```
rust-lab
├── Cargo.toml              Workspace（每个练习是一个 crate）
├── 01_basics               cargo、类型、模式匹配、struct/enum、模块
├── 02_ownership            所有权、借用、生命周期（对照 C++ RAII / move）
├── 03_traits_generics      trait、泛型、trait object、迭代器、闭包
├── 04_error_handling       Result、?、thiserror / anyhow、panic 边界
├── 05_concurrency          线程、Arc/Mutex/RwLock、channel、atomics、Send/Sync
├── 06_async_tokio          Future、async/await、tokio、select!、取消、背压
├── 07_networking           TCP 帧协议、axum HTTP、SSE 流式输出、中间件
├── 08_grpc                 tonic + prost、双向流 RPC、服务间通信
├── 09_performance          criterion、flamegraph、零拷贝(bytes)、内存分配、SIMD
├── 10_unsafe_ffi           unsafe、调用 C/C++/CUDA、PyO3 暴露给 Python
└── 11_projects             三个递进项目（见下）
```

## 学习路线（每周 ~8–10 小时，约 12 周）

| 周 | 模块 | 关键产出 |
| -- | ---- | -------- |
| 1  | 01_basics | 读完 *The Rust Book* 1–6 章；写一个命令行 tokenizer（按空格/BPE 表切词） |
| 2  | 02_ownership | 实现一个 `Tensor` 结构（owned / view / slice），体会借用检查 |
| 3  | 03_traits_generics | `trait Model { fn forward(&self, x: &Tensor) -> Tensor; }` + 多个后端实现 |
| 3  | 04_error_handling | 给前面的代码加完整错误类型；理解库用 thiserror、应用用 anyhow |
| 4  | 05_concurrency | 手写线程池 + 有界队列（对照 cpp-lab TinyScheduler） |
| 5–6 | 06_async_tokio | **重点**。读 *Tokio tutorial*，完成 mini-redis；理解 cancellation safety |
| 7  | 07_networking | axum 写 OpenAI 兼容 `/v1/chat/completions`，用 SSE 逐 token 流式返回 |
| 8  | 08_grpc | tonic 写 router ↔ worker 的 gRPC，带 server-streaming |
| 9  | 09_performance | 给网关做压测（oha / wrk）+ flamegraph，找出并消除一个瓶颈 |
| 10 | 10_unsafe_ffi | 用 FFI 调用 cpp-lab 的 TinyLinear matmul；用 PyO3 写一个 Python 扩展 |
| 11–12 | 11_projects | 完成 TinyGateway + TinyBatcher |

> 06（async）和 07（网络）是整个 lab 的心脏。前面可以快，这两块必须慢。

## 11_projects：三个递进项目

| 项目 | 内容 | 对标真实系统 |
| ---- | ---- | ------------ |
| **TinyKV** | tokio 实现的 KV 服务器：自定义帧协议、并发连接、持久化日志 | mini-redis |
| **TinyGateway** | OpenAI 兼容 LLM 网关：SSE 流式、多后端负载均衡、限流、超时/重试、健康检查、Prometheus 指标 | TGI router、SGLang router、LiteLLM |
| **TinyBatcher** | 连续批处理（continuous batching）调度器：请求队列、按 token 预算组 batch、PagedAttention 式 KV block 分配器、抢占；用 candle 跑一个小模型 | vLLM scheduler、TGI、mistral.rs |

TinyBatcher 是 `distributed-system-lab` 里分布式推理部分的单机基础，最终会合入 **InferMesh**。

## 和其他 lab 的关系

```
cpp-lab   ─┐  内存 / 并发 / 数值计算直觉
cuda-lab  ─┤  GPU kernel、显存、stream
rust-lab  ─┤  异步服务、调度器、网关（本 lab）
           └──▶ distributed-system-lab ──▶ InferMesh
```

## 核心资料

- *The Rust Programming Language*（The Book）— 01–05
- *Rust for Rustaceans*（Jon Gjengset）— 进阶，02/03/09/10 反复看
- *Rust Atomics and Locks*（Mara Bos）— 05 必读
- Tokio tutorial（mini-redis）— 06
- *Zero To Production in Rust* — 07 的 axum 服务工程化
- 源码阅读：`huggingface/text-generation-inference/router`、`EricLBuehler/mistral.rs`、`huggingface/candle`

## Build

```bash
cargo run -p hello          # 跑某个练习
cargo test                  # 跑整个 workspace 的测试
cargo build --release       # release（保留符号，方便 flamegraph）
```

新练习：在对应模块下 `cargo new <name>`，然后加到根 `Cargo.toml` 的 `members` 里。
注意 package 名不能以数字开头（目录可以叫 `01_basics`，crate 不行）。
