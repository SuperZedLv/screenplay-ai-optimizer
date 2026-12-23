# screenplay-ai-optimizer

**2.3.0 — 三阶段分权执行与眼部专项范围锁定**

本仓库提供完整的剧本优化总控 Skill，按用户真实工作步骤分阶段运行：

1. 简化剧本 Skill：只负责简化，完成后停止并等待下一步安排。
2. 跳跃导演 Skill：用户安排后先复述理解，等待确认，再由多 Agent 协同优化人物表演和逐场人物信息。
3. 眼部情绪专项：用户明确授权后，只做眼部视觉风险最小修订，不覆盖跳跃导演基准稿。

## 核心目录

- `SKILL.md`：完整总控 Skill，包含三个阶段、确认门禁、Agent 分工、保护规则、眼部专项和验收标准。
- `skills/simplify-script/SKILL.md`：原始简化剧本 Skill（只读）。
- `skills/tiaoyue-director/`：原始跳跃导演 Skill 与 references（只读）。
- `agents/`：只读 QA 审查说明。
- `docs/WORKFLOW.md`：三阶段流程说明。
- `docs/REGRESSION-TEST.md`：通用回归协议及真实 35 集样本的字段级验收基准。
- `docs/VERSION.md`、`docs/CHANGELOG.md`：版本记录。

## 关键约束

- 阶段一仅调用简化剧本 Skill，完成后不自动进入阶段二。
- 阶段二必须先向用户说明理解和修改范围，等待确认后才能启动多 Agent。
- 不修改台词内容、标点和顺序，不改变剧情框架。
- 逐场核对人物表、人物出场顺序和重复人物区分；群演不列入“人物:”列表后。
- 阶段三只修改眼部发光风险相关文字，非眼部差异必须为 0。
- 跳跃导演基准稿 BASELINE 冻结只读，眼部修订稿独立保存。
- 原始两个 Skill 及 references 不在本次修改范围内。

## 安装

将仓库克隆到对应 Agent 的 skills 目录，确保根目录直接包含 `SKILL.md`，然后调用 `$screenplay-ai-optimizer`。

## 重要说明

Skill 文档定义了执行契约，但不能单方面强制宿主提供独立会话或真正的并行 Agent。实际执行能力必须如实报告。2.3.0 的流程规范更新不代表新的模型输出 A/B 回归已经通过。
