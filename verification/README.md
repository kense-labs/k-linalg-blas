# 有限域契约验证

- 实现提交 `3ea350855a392d47c70f0f99d6600eef98aa1d2c`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 稠密矩阵乘法 GEMM（C = alpha * A * B + beta * C），校验维度与有限值并返回形状诊断。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 24 个，为假的有 8 个。
- 输入边界为矩阵维度 m,k,n 在 0..3 与 alpha/beta 组合共 48 组状态，对照独立标量三重循环结果。
- 契约文件 SHA-256 为 `2158cae243575a9e54d9fe99c4b4b46b1bdcb3fd435fddc1cd9c3f976120c67b`。

## 结果

```text
states: 63 generated, 32 distinct, 0 left on queue, depth 2
actions (times enabled): Done=31 Evaluate=31
VERDICT: PASS
states: 65 generated, 33 distinct, 0 left on queue, depth 2
actions (times enabled): Done=32 Evaluate=32
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if m < 1 || k < 1 || n < 1 || m > 16 || k > 16 || n > 16 {` 改为 `    if m < 1 || k < 1 || n < 1 || m >= 16 || k > 16 || n > 16 {` 后，第 24 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
