# k-etl-debezium

K0748 · 变更信封映射 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Debezium 变更信封解包器，校验 op(c/u/d/r) 与 before/after 载荷存在性契约，映射为统一记录或墓碑。

## 架构与安装

根门面 [`etl_debezium.k`](etl_debezium.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import etl_debezium;`：

```sh
k add kense-labs/k-etl-debezium --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](etl_debezium.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：操作码 c/u/d/r/x 与 before/after 存在组合共 20 组信封解包。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
