# k-business-invoice

K1883 · 发票文档模型 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

发票文档金额汇总模型，校验小计、折扣不超过小计与万分比税率 (0..5000 bps)，保证实付总额非负守恒。

## 架构与安装

根门面 [`business_invoice.k`](business_invoice.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import business_invoice;`：

```sh
k add kense-labs/k-business-invoice --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](business_invoice.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：小计、折扣超额与税率边界共 16 组发票金额计算验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
