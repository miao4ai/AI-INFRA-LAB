# 02_ownership — 所有权、借用、生命周期

## 知识点

- move / copy / clone；对照 C++：Rust 默认 move，且 move 后原变量不可用
- `&T` 与 `&mut T`：同一时刻 N 个只读 或 1 个可写
- slice（`&[T]`、`&str`）、生命周期标注 `'a`、生命周期省略规则
- `Drop` = RAII

## 练习

1. `tensor`：`Tensor { shape: Vec<usize>, data: Vec<f32> }`，实现 `view(&self) -> TensorView<'_>`、`row(&self, i) -> &[f32]`
2. 故意写出 5 个编译不过的借用错误，逐个解释并修复（写进 NOTES.md）
3. 实现一个返回最长 token 的 `fn longest<'a>(a: &'a str, b: &'a str) -> &'a str`

## 完成标准

能解释 borrow checker 的每一条报错，而不是靠 `.clone()` 绕过。

## 资料

The Book 4、10.3 章；cpp-lab/03_oop/move_semantics 对照
