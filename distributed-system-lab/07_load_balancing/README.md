# 07_load_balancing — 负载均衡与尾延迟

## 知识点

- round-robin、least-connections、Power of Two Choices（P2C）
- 一致性哈希路由（有状态服务、缓存亲和性）
- 尾延迟：*The Tail at Scale*，hedged request
- 限流（token bucket）、load shedding、排队论直觉（Little's Law）

## 练习

1. 写一个模拟器：100 个后端、异构延迟，对比 RR / random / P2C / least-loaded 的 p99
2. 把 P2C 和一致性哈希加进 TinyGateway

## 完成标准

一张对比图 + 一段分析：为什么 P2C 这么好用。

## 资料

The Tail at Scale；The Power of Two Choices 论文
