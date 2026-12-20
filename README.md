# k-async-cancel

K0141 · 取消与截止时间 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

协作式取消树，支持截止时间、完成和一次性终态通知。由单一事件循环驱动，最多 256 个节点。

## 架构与安装

公开接口与实现位于 [`async_cancel.k`](async_cancel.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import async_cancel;`：

```sh
k add kense-labs/k-async-cancel --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](async_cancel.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：父子各有完成、取消两个操作，枚举长度 4 的全部序列，检查首个终态保留。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
