# k-async-cancel

K 语言的取消与截止时间库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

协作式取消树，支持截止时间、完成和一次性终态通知。由单一事件循环驱动，最多 256 个节点。

## 使用

```k
import async_cancel from "kense-labs/k-async-cancel@main";
```

[实际接口](async_cancel.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为父子各有完成、取消两个操作，枚举长度 4 的全部序列，检查首个终态保留。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
