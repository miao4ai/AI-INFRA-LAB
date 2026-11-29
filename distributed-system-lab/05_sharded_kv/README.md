# 05_sharded_kv — ★ 分片 KV

## 知识点

- 分片：range vs hash；一致性哈希与虚拟节点
- 每个 shard 一个 Raft group（Multi-Raft）
- 配置服务（shard controller）
- 分片迁移：在线搬数据、迁移期间的请求处理

## 练习

1. shard controller（本身也是 Raft 服务）
2. 多 group 分片 KV，支持加/减 group 后重平衡
3. 把 rust-lab 的 TinyKV 升级成这个系统，跑在 Pi 集群上

## 完成标准

迁移过程中客户端读写不报错、不丢数据。

## 资料

MIT 6.5840 Lab 5；TiKV 架构文档；Dynamo 论文
