# 05_concurrency — 线程与共享状态

## 知识点

- `std::thread`、`scope` 线程
- `Arc` / `Mutex` / `RwLock` / `Condvar`
- `mpsc` channel、crossbeam channel
- atomics 与内存序（Relaxed / Acquire / Release / SeqCst）
- `Send` / `Sync` 是怎么在编译期阻止数据竞争的

## 练习

1. `threadpool`：固定 worker + 有界任务队列 + 优雅关闭（对照 cpp-lab TinyScheduler）
2. 并行 matmul：按行切分给线程，对比单线程加速比
3. 用 `AtomicU64` 实现一个无锁的请求计数器 / token 吞吐统计

## 完成标准

一个能正确 shutdown、不丢任务的线程池。

## 资料

Rust Atomics and Locks 1–6 章
