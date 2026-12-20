# k-terminal-tabs

K1253 · 终端页签 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

终端多页签栏切换器，支持相对左右步进循环切换与直接索引定位，拒绝空页签栏。

## 架构与安装

根门面 [`terminal_tabs.k`](terminal_tabs.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import terminal_tabs;`：

```sh
k add kense-labs/k-terminal-tabs --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](terminal_tabs.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：页签数、当前页签、绝对/相对模式与目标值共 48 组终端页签验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
