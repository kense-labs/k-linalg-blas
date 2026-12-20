# k-linalg-blas

K1603 · 基础代数绑定 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 稠密矩阵乘法 GEMM（C = alpha * A * B + beta * C），校验维度与有限值并返回形状诊断。

## 架构与安装

根门面 [`linalg_blas.k`](linalg_blas.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import linalg_blas;`：

```sh
k add kense-labs/k-linalg-blas --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](linalg_blas.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：矩阵维度 m,k,n 在 0..3 与 alpha/beta 组合共 48 组状态，对照独立标量三重循环结果。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
