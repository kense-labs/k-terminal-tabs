# 有限域契约验证

- 实现提交 `22b050b486e61e5cae4357ff1bede862aaa48d58`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为终端多页签栏切换器，支持相对左右步进循环切换与直接索引定位，拒绝空页签栏。
- [独立判据及枚举](model.k) 生成 48 个观察值，期望为真的有 18 个，为假的有 30 个。
- 输入边界为页签数、当前页签、绝对/相对模式与目标值共 48 组终端页签验证。
- 契约文件 SHA-256 为 `deabb10239549a534b977b3b304b1380df0fc2ae04d2169b75833bc45dd43d7d`。

## 结果

```text
states: 95 generated, 48 distinct, 0 left on queue, depth 2
actions (times enabled): Done=47 Evaluate=47
VERDICT: PASS
states: 97 generated, 49 distinct, 0 left on queue, depth 2
actions (times enabled): Done=48 Evaluate=48
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let next = ((cur + arg) % count + count) % count;` 改为 `    let next = cur;` 后，第 28 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
