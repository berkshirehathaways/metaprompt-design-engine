#!/bin/bash
# Metaprompt Design Engine — Claude Code Skill Installer

SKILL_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills/omc-learned/prompt-designer"
SKILL_URL="https://raw.githubusercontent.com/berkshirehathaways/metaprompt-design-engine/main/skill/SKILL.md"

echo "Installing prompt-designer skill..."

mkdir -p "$SKILL_DIR"
curl -fsSL "$SKILL_URL" -o "$SKILL_DIR/SKILL.md"

if [ $? -eq 0 ]; then
  echo "✓ Installed to $SKILL_DIR/SKILL.md"
  echo "→ Claude Code에서 '프롬프트 만들어줘' 또는 /oh-my-claudecode:prompt-designer 로 사용하세요"
else
  echo "✗ 설치 실패. curl이 설치되어 있는지 확인하세요."
  exit 1
fi
