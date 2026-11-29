# 09_performance — 性能分析与优化

## 知识点

- criterion 微基准、oha/wrk 压测
- cargo-flamegraph / samply 火焰图
- 减少分配：`Bytes`/`BytesMut` 零拷贝、对象复用、`SmallVec`
- allocator：jemalloc / mimalloc
- `std::simd` / auto-vectorization、`#[inline]`、release profile 调优

## 练习

1. 对 07 的网关压测，记录 p50/p99 延迟、QPS
2. 火焰图找热点，至少做一次优化并量化收益（写进 NOTES.md）
3. criterion 对比 naive vs 向量化的 softmax / dot product

## 完成标准

一份 before/after 性能报告。

## 资料

The Rust Performance Book；Rust for Rustaceans 第 9 章
