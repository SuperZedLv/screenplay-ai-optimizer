# screenplay-ai-optimizer

剧本 AI 制作前处理总控 Skill。总控入口位于根目录 `SKILL.md`；两个原始 Skill 作为独立依赖保留，不把它们压缩改写成摘要。

## 目录

- `SKILL.md`：唯一总控入口。
- `skills/simplify-script/SKILL.md`：原始简化剧本 Skill。
- `skills/tiaoyue-director/`：跳跃导演 Skill 及其 references/agents。
- `references/original-tiaoyue-package/`：跳跃导演 V1.2.1 原始部署包完整归档。
- `agents/`：四个只读校对 Agent。
- `docs/`：流程、版本和变更记录。

## 执行模式

- 只有原始剧本：简化剧本 → 跳跃导演 → 冻结基线 → 眼部专项最小修正 → 只读校对。
- 已有认可最终稿：直接冻结为基线，只做眼部专项最小修正，不重跑前两个 Skill。

原始 Skill 文件按只读依赖管理。修改原 Skill 必须单独升版本并记录差异。
