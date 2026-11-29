# 03_traits_generics — Trait、泛型、迭代器、闭包

## 知识点

- trait 定义 / 默认实现 / trait bound / `where`
- 静态分发（泛型）vs 动态分发（`dyn Trait`、`Box<dyn Trait>`）—— 对照 C++ 模板 vs 虚函数
- 关联类型、`Iterator`、`impl Trait`
- 闭包与 `Fn` / `FnMut` / `FnOnce`
- 常用 trait：`Clone` `Debug` `Default` `From/Into` `Display`

## 练习

1. `trait Backend { fn forward(&self, x: &Tensor) -> Tensor; }`，实现 `CpuBackend`、`MockGpuBackend`
2. 用 `Vec<Box<dyn Backend>>` 做一个 backend 注册表，按名字选择
3. 给 `Tensor` 实现自定义迭代器 + `map/filter/zip` 链式实现 softmax

## 完成标准

能判断什么时候用泛型、什么时候用 trait object。

## 资料

The Book 10、13、17 章；Rust for Rustaceans 第 2 章
