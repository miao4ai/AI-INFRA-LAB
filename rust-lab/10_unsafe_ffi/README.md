# 10_unsafe_ffi — Unsafe、FFI 与 Python 绑定

## 知识点

- unsafe 的五种超能力、裸指针、如何写出 sound 的 safe 封装
- `extern "C"`、bindgen / cxx 调用 C/C++
- 调用 CUDA 库（cudarc）—— 在 Jetson 上跑
- PyO3 + maturin：把 Rust 暴露成 Python 模块（vLLM/SGLang 生态都是 Python 前端）

## 练习

1. 用 cxx 调用 cpp-lab/10_projects/TinyLinear 的 matmul
2. PyO3 写 `fast_tokenizer` Python 扩展，对比纯 Python 速度
3.（Jetson）用 cudarc 跑 cuda-lab 的 vector_add kernel

## 完成标准

Python `import` 你的 Rust 模块。

## 资料

Rustonomicon；PyO3 user guide；cxx.rs
