# screenplay-ai-optimizer

A single-entry Codex Skill that preserves the original Simplify Screenplay and Tiaoyue Director workflows, then applies a narrowly scoped eye-visual safety pass and regression checks.

## Version
2.1.0 (baseline-preserving workflow)

## Important behavior
- If an approved final AI production script already exists, treat it as the immutable baseline. Do not rerun either original Skill over the whole script.
- Only patch explicit human-eye self-emission risks; preserve natural environmental reflections and all established supernatural creature/character effects.
- Lock dialogue, action lines, character tables, numbering, scheduling, scene-count fields, audio-source fields, bilingual identity notes, and formatting.
- Review agents are read-only and must not rewrite the master script.

## Planned repository layout
- `SKILL.md`: single entry point and orchestration rules.
- `references/original-simplify/SKILL.md`: original Simplify Screenplay Skill, verbatim.
- `references/original-tiaoyue-package/`: original Tiaoyue Director package, verbatim.
- `agents/`: read-only QA roles.
- `manifest.json`: file hashes and provenance.

Call from Codex with `$screenplay-ai-optimizer`.

This repository is initialized with the project contract. The full source bundle and exact source-file preservation must be committed before treating this repository as a production-ready installation.
