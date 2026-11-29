# 06_async_tokio — 异步编程与 Tokio（核心模块）

## 知识点

- `Future` 是什么、poll 模型、为什么 async fn 是状态机
- tokio runtime：多线程调度器、`spawn`、`spawn_blocking`（GPU/CPU 重计算不能阻塞 runtime）
- `tokio::sync`：`mpsc` / `oneshot` / `broadcast` / `watch` / `Semaphore`
- `select!`、超时、**取消安全（cancellation safety）**
- 背压（bounded channel）、优雅关闭（CancellationToken）

## 练习

1. 跟着 Tokio tutorial 完成 mini-redis
2. `async_batcher`：请求通过 mpsc 进来，后台任务每 10ms 或攒够 N 个就组 batch，结果用 oneshot 回传 —— **这就是推理服务 dynamic batching 的骨架**
3. 给 batcher 加：超时、客户端断开时取消、Semaphore 限制并发

## 完成标准

async_batcher 能在 1 万并发请求下稳定运行，无泄漏。

## 资料

Tokio tutorial；Async Rust book；Jon Gjengset 的 Crust of Rust: async/await
