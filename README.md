# k-science-diff

K1625 · 数值微分 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

中心有限差分与 Richardson 外推数值微分器，计算一阶与二阶导数并给出截断误差估计。

## 架构与安装

根门面 [`science_diff.k`](science_diff.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import science_diff;`：

```sh
k add kense-labs/k-science-diff --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](science_diff.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：步长 h、求导点 x 与多项式系数共 32 组状态，对照解析导数。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
