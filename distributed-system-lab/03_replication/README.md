# 03_replication — 复制

## 知识点

- 主备复制、同步 vs 异步复制
- 链式复制（Chain Replication）
- quorum 读写（R + W > N）
- 脑裂与 fencing token

## 练习

1. 主备 KV：primary 同步复制到 backup，由一个（暂时单点的）view service 决定谁是主
2. 故意制造脑裂，然后用 epoch/fencing 修复

## 完成标准

kill 主节点后数据不丢、不出现两个主。

## 资料

Chain Replication 论文；MIT 6.5840 VM-FT 那一讲
