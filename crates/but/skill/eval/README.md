# Tier 4 Integration Eval Harness

This directory implements Tier 4 testing from `../RESEARCH.md`: run a real Claude Code agent against a disposable repository and assert behavior from command traces and final `but status --json`.

## What it tests

- Real `but` binary execution (`target/debug/but`)
- Real Git repository state changes in per-test fixtures
- Skill-guided behavior from installed `.claude/skills/gitbutler`
- Command sequencing and flag compliance (`--json`, `--status-after`, `--changes`)

## Prerequisites

- `ANTHROPIC_API_KEY` is set
- Node.js 20+
- Rust toolchain installed

## Install dependencies

```bash
cd crates/but/skill/eval
npm install
```

## Run evals

```bash
# One run of each scenario
npm run eval

# Repeat scenarios for variance tracking
npm run eval:repeat

# Open promptfoo report UI
npm run view
```

## Files

- `promptfooconfig.yaml`: Tier 4 scenarios and assertion wiring
- `assertions/but-assertions.ts`: shared assertion logic loaded directly by promptfoo (`file://...:functionName`)
- `providers/but-integration.ts`: source for the promptfoo custom provider
- `dist/providers/but-integration.js`: compiled provider used by promptfoo
- `setup-fixture.sh`: creates disposable repositories and installs the skill into each fixture

## Debugging

Set `keep_fixtures: true` under `providers[].config` in `promptfooconfig.yaml` to preserve fixture directories in provider output while debugging.
