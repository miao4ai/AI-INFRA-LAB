# 04_raft — ★ Raft 共识（重点模块）

## 知识点

- leader 选举、随机超时、term
- 日志复制、commit index、日志匹配性质
- 安全性：为什么只提交当前 term 的日志
- 持久化（currentTerm / votedFor / log）、崩溃恢复
- 快照与日志压缩
- 线性一致读：ReadIndex / lease read

## 练习

按 6.5840 Lab 3 的顺序分阶段做（用 Rust + 01 的 SimNetwork）：
1. 3A：选主
2. 3B：日志复制
3. 3C：持久化 + 崩溃恢复
4. 3D：快照
5. 在 Raft 上做一个线性一致的 KV 服务（Lab 4）
6. 写一个测试 harness：随机分区、随机重启、随机丢包，每个测试跑 1000 次

## 完成标准

所有测试连续 1000 次通过；能在白板上讲清楚 Figure 2 每一条规则。

## 资料

Raft extended 论文 Figure 2；Students' Guide to Raft；参考实现 tikv/raft-rs、openraft（写完自己的再看）
