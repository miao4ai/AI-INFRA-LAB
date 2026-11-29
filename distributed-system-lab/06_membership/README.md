# 06_membership — 成员管理与故障检测

## 知识点

- 心跳与超时的权衡（误判 vs 检测延迟）
- SWIM：间接探测、gossip 传播成员变化
- 租约（lease）与 leader lease
- 服务发现：etcd / Consul 的用法与原理

## 练习

1. Rust 实现简化版 SWIM，在 Pi 集群上测检测时间与误判率
2. 用 etcd 做推理 worker 的注册 + 心跳租约，worker 掉线自动从路由表移除

## 完成标准

worker 进程被 kill 后 N 秒内从路由中消失。

## 资料

SWIM 论文；etcd 文档；hashicorp/memberlist
