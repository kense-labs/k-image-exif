# 有限域契约验证

- 实现提交 `0e0f3f5b872f85645c117d3b7dcf1118813a9a00`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K EXIF 拍摄标签解析器，校验 Exif\0\0 魔数、方向码(1..8)、有理数分母非零约束与 ISO/曝光计算。
- [独立判据及枚举](model.k) 生成 40 个观察值，期望为真的有 8 个，为假的有 32 个。
- 输入边界为EXIF 头标志、方向码 0..9、曝光分母 0/1000 与 ISO 组合共 40 组 EXIF 验证。
- 契约文件 SHA-256 为 `88ba5ce4e62a4125fbc8ff3390d1abfc829a3ab8edb03fb68ebd78f48a232072`。

## 结果

```text
states: 79 generated, 40 distinct, 0 left on queue, depth 2
actions (times enabled): Done=39 Evaluate=39
VERDICT: PASS
states: 81 generated, 41 distinct, 0 left on queue, depth 2
actions (times enabled): Done=40 Evaluate=40
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if req.orientation < 1 || req.orientation > 8 {` 改为 `    if req.orientation < 0 || req.orientation > 8 {` 后，第 3 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
