# 08_collective_comm — 集合通信

## 知识点

- point-to-point vs collective：broadcast / reduce / allreduce / allgather / reduce-scatter / all-to-all
- ring allreduce、tree allreduce 的带宽与延迟分析（α-β 模型）
- NCCL、NVLink / PCIe / InfiniBand / RDMA 带宽量级
- allreduce = reduce-scatter + allgather

## 练习

1. Pi 集群上用 MPI 手写 ring-allreduce，和 MPI_Allreduce 对比（与 PiHPC-Lab 联动）
2. torch.distributed（gloo，本地 CPU 多进程）跑每种 collective，测不同消息大小的耗时
3.（云 GPU）nccl-tests 跑 all_reduce_perf，理解 busbw

## 完成标准

能用 α-β 模型估算给定大小的 allreduce 耗时。

## 资料

Bringing HPC Techniques to Deep Learning（Baidu ring allreduce）；NCCL 文档
