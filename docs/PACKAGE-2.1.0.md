# screenplay-ai-optimizer 2.2.0 包清单

本清单对应仓库 `main` 分支的 2.2.0 版本。当前包文件数按提交时仓库树核对；如后续新增文件，应同步更新本清单。文件数量不代表模型行为等效已通过测试。

- [总控入口](../SKILL.md)
- [原始简化剧本 Skill](../skills/simplify-script/SKILL.md)（只读依赖）
- [跳跃导演 Skill](../skills/tiaoyue-director/SKILL.md)及其 references（只读依赖）
- [跳跃导演 V1.2.1 原始部署包](../references/original-tiaoyue-package/)
- [四个只读 QA 审查说明](../agents/)
- [工作流程](WORKFLOW.md)
- [版本信息](VERSION.md)
- [变更记录](CHANGELOG.md)
- [回归测试协议](REGRESSION-TEST.md)

## 安装

将仓库克隆到 Codex/兼容 Agent 的 skills 目录，确保根目录直接包含 `SKILL.md`，然后调用 `$screenplay-ai-optimizer`。

## 发布限制

2.2.0 完成了调度边界修正，但尚未完成真实模型的 A/B 回归测试。上线前应按 [回归测试协议](REGRESSION-TEST.md) 执行。
