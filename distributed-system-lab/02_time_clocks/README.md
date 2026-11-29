# 02_time_clocks — 时间与时钟

## 知识点

- 物理时钟漂移、NTP 的局限
- happens-before、Lamport 时钟
- 向量时钟：检测并发冲突
- Hybrid Logical Clock（CockroachDB 用的）

## 练习

1. 实现 Lamport 时钟和向量时钟，模拟 3 个进程的消息交换，输出 happens-before 关系
2. 用向量时钟做一个多主 KV 的冲突检测（sibling values）

## 完成标准

能判断任意两个事件是因果关系还是并发。

## 资料

Lamport 1978 *Time, Clocks, and the Ordering of Events*
