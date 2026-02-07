#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="${BUT_EVAL_REPO_ROOT:-$(cd "$SCRIPT_DIR/../../../../" && pwd)}"
BUT_BIN="${BUT_EVAL_BUT_BIN:-$REPO_ROOT/target/debug/but}"
SKILL_INSTALL_PATH=".claude/skills/gitbutler"

if [[ ! -x "$BUT_BIN" ]]; then
  cargo build -p but --manifest-path "$REPO_ROOT/Cargo.toml"
fi

FIXTURE_DIR="$(mktemp -d)"
FIXTURE_DIR="$(cd "$FIXTURE_DIR" && pwd -P)"
APP_DATA_DIR="$FIXTURE_DIR/.but-data"
git init --initial-branch=main "$FIXTURE_DIR" >/dev/null
git -C "$FIXTURE_DIR" config user.name "Tier4 Eval"
git -C "$FIXTURE_DIR" config user.email "tier4-eval@example.com"
git -C "$FIXTURE_DIR" commit --allow-empty -m "init" >/dev/null
mkdir -p "$APP_DATA_DIR"
{
  echo ".but-data/"
  echo ".claude/"
  echo ".tmp/"
} >>"$FIXTURE_DIR/.git/info/exclude"

E2E_TEST_APP_DATA_DIR="$APP_DATA_DIR" "$BUT_BIN" -C "$FIXTURE_DIR" setup >/dev/null
E2E_TEST_APP_DATA_DIR="$APP_DATA_DIR" "$BUT_BIN" -C "$FIXTURE_DIR" skill install --path "$SKILL_INSTALL_PATH" >/dev/null

echo "$FIXTURE_DIR"
