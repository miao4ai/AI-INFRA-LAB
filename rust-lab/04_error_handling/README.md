# 04_error_handling — 错误处理

## 知识点

- `Result<T, E>`、`?` 运算符、`From` 自动转换
- 库：`thiserror` 定义结构化错误；应用：`anyhow` + context
- `panic!` 只用于不变量被破坏；服务里不要让一个请求 panic 掉整个进程

## 练习

1. 定义 `InferError { ModelNotFound, InvalidInput, Timeout, BackendFailure }`
2. 把 01–03 的练习改成全程返回 Result，main 里统一打印错误链

## 完成标准

服务代码里零 `unwrap()`（测试除外）。

## 资料

The Book 9 章；thiserror / anyhow 文档
