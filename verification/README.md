# 有限域契约验证

- 实现提交 `0197fc877cee3685bf8814186cf85d186726e862`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为办公文档共享样式表解析器，沿样式继承链（子样式 -> 父样式 -> Normal 根样式）解析字号与加粗属性并拒绝未知样式 ID。
- [独立判据及枚举](model.k) 生成 45 个观察值，期望为真的有 24 个，为假的有 21 个。
- 输入边界为样式 ID（Normal/Heading/Quote/Code/未知）与局部覆写共 36 组共享样式查询验证。
- 契约文件 SHA-256 为 `a2fa584f85db67ca8e2ea09a1ae45ff378978818ec042c5bdafc7b1d4984f955`。

## 结果

```text
states: 89 generated, 45 distinct, 0 left on queue, depth 2
actions (times enabled): Done=44 Evaluate=44
VERDICT: PASS
states: 91 generated, 46 distinct, 0 left on queue, depth 2
actions (times enabled): Done=45 Evaluate=45
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let bold = if local_bold >= 0 { local_bold == 1 } else { base_bold };` 改为 `    let bold = base_bold;` 后，第 5 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
