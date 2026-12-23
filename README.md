# screenplay-ai-optimizer

**2.2.0 — 调度器与原始 Skill 解耦**

统一调度入口位于根目录 `SKILL.md`。本项目保留简化剧本 Skill 与跳跃导演 Skill 的原始文件及参考资料；总控不再定义具体剧本改写规则。

## 目录

- `SKILL.md`：唯一流程控制入口。
- `skills/simplify-script/SKILL.md`：原始简化剧本 Skill（只读）。
- `skills/tiaoyue-director/`：跳跃导演 Skill 及其 references（只读）。
- `references/original-tiaoyue-package/`：跳跃导演 V1.2.1 原始部署包归档。
- `agents/`：四份只读 QA 审查说明。
- `docs/`：工作流、版本、变更、包清单和回归测试协议。

## 2.2.0 核心边界

1. 总控只做调度、文件保护、阶段管理和报告。
2. 两个原始 Skill 分阶段调用，不把它们改写成总控摘要。
3. 优先使用宿主支持的独立执行上下文；若无法隔离，必须报告串扰风险。
4. QA 只读，不自动修复剧本。
5. 眼部专项仅在明确启用时运行，且不能扩展到其他导演内容。
6. 原始文件、阶段产物和导演基线均不得被覆盖。

## 执行模式

- 原始剧本：简化 Skill → 跳跃导演 Skill → 冻结导演基线 →（可选专项）→ 只读 QA。
- 用户认可最终稿：冻结为基线 →（可选专项）→ 只读 QA，不重跑前两个 Skill。

## 重要说明

Skill 文件不能单方面强制宿主提供独立会话。是否真正隔离取决于 Codex/Claude 等宿主的运行能力，必须在每次执行报告中如实说明。2.2.0 尚不代表已通过模型输出等效回归测试。

## 安装

将仓库克隆到对应 Agent 的 skills 目录，确保根目录直接包含 `SKILL.md`，然后调用 `$screenplay-ai-optimizer`。
