# 有限域契约验证

- 实现提交 `2fc358259a783ce23169edbb1acf4be108cbc702`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为协作式取消树，支持截止时间、完成和一次性终态通知。由单一事件循环驱动，最多 256 个节点。
- [独立判据及枚举](model.k) 生成 257 个观察值，期望为真的有 157 个，为假的有 100 个。
- 输入边界为父子各有完成、取消两个操作，枚举长度 4 的全部序列，检查首个终态保留。
- 契约文件 SHA-256 为 `a8f4533a22dea83943a25b607cc5f135d8e1713a18a9eb1d0f2b9ca206cd0b4b`。

## 结果

```text
states: 513 generated, 257 distinct, 0 left on queue, depth 2
actions (times enabled): Done=256 Evaluate=256
VERDICT: PASS
states: 515 generated, 258 distinct, 0 left on queue, depth 2
actions (times enabled): Done=257 Evaluate=257
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if t.status[i] != 0 { return false; }` 改为 `    if t.status[i] == 1 { return false; }` 后，第 1 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
