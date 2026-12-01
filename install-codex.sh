#!/bin/sh
# Codex에 스킬만 링크로 설치 (플러그인 설치 대신 쓰는 가장 단순한 방법)
set -e
mkdir -p "$HOME/.codex/skills"
ln -sfn "$(cd "$(dirname "$0")" && pwd)/skills/token-saver" "$HOME/.codex/skills/token-saver"
echo "installed: ~/.codex/skills/token-saver"
