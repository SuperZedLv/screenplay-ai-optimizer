# screenplay-ai-optimizer 2.3.0 包清单

本版本将总控 Skill 升级为完整的三阶段执行规范。

## 核心文件

- [总控 Skill](../SKILL.md)：阶段一简化、阶段二跳跃导演、阶段三眼部专项的完整执行规则。
- [原始简化剧本 Skill](../skills/simplify-script/SKILL.md)：只读依赖。
- [原始跳跃导演 Skill](../skills/tiaoyue-director/SKILL.md)及 references：只读依赖。
- [QA 01](../agents/01-script-integrity.md)
- [QA 02](../agents/02-character-production-fields.md)
- [QA 03](../agents/03-performance-baseline.md)
- [QA 04](../agents/04-eye-visual-risk.md)：眼部专项只读审查。
- [三阶段工作流程](WORKFLOW.md)
- [回归测试协议](REGRESSION-TEST.md)
- [版本信息](VERSION.md)
- [变更记录](CHANGELOG.md)

## 关键执行门禁

1. 阶段一只调用简化剧本 Skill，完成后停止等待用户安排。
2. 阶段二先复述理解并等待用户确认，确认后才调用多 Agent。
3. 阶段三必须用户明确授权，输入为只读 BASELINE。
4. 眼部专项只允许最小眼部相关修改，非眼部差异为 0。
5. 台词、剧情框架和有效制作字段必须保护。
6. 原始 Skill、references 和 BASELINE 不得覆盖。

## 回归样本说明

`docs/REGRESSION-TEST.md` 包含用户提供的一个 35 集、72 场、398 条英文对白的实际对比样本。该样本用于字段级专项验收，不代表所有剧本均有相同数量。

## 发布说明

2.3.0 完成流程与边界规范更新。新的模型输出 A/B 回归尚未运行，不应声称生成效果已通过验证。
