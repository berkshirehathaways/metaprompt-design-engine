#!/bin/bash
# Metaprompt Design Engine — Installer

BASE_URL="https://raw.githubusercontent.com/berkshirehathaways/metaprompt-design-engine/main"
MODE="${1:-auto}"

install_omc_skill() {
  SKILL_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills/omc-learned/prompt-designer"
  echo "→ oh-my-claudecode 스킬로 설치 중..."
  mkdir -p "$SKILL_DIR"
  curl -fsSL "$BASE_URL/skill/SKILL.md" -o "$SKILL_DIR/SKILL.md"
  if [ $? -eq 0 ]; then
    echo "✓ 설치 완료: $SKILL_DIR/SKILL.md"
    echo "✓ 사용법: '프롬프트 만들어줘' 또는 /oh-my-claudecode:prompt-designer"
  else
    echo "✗ 설치 실패"
    exit 1
  fi
}

install_claude_md() {
  CLAUDE_MD="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/CLAUDE.md"
  SNIPPET_URL="$BASE_URL/claude-md-snippet.md"
  echo "→ CLAUDE.md에 추가 중..."

  # 이미 설치되어 있는지 확인
  if [ -f "$CLAUDE_MD" ] && grep -q "프롬프트 설계 요청 처리 방식" "$CLAUDE_MD"; then
    echo "✓ 이미 설치되어 있습니다: $CLAUDE_MD"
    exit 0
  fi

  mkdir -p "$(dirname "$CLAUDE_MD")"
  curl -fsSL "$SNIPPET_URL" | sed -n '/^## CLAUDE.md에 추가할 내용/{n;/^```markdown$/,/^```$/{/^```/d;p}}' >> "$CLAUDE_MD"

  if [ $? -eq 0 ]; then
    echo "✓ 추가 완료: $CLAUDE_MD"
    echo "✓ 새 Claude Code 세션부터 자동 적용됩니다"
  else
    echo "✗ 설치 실패"
    exit 1
  fi
}

if [ "$MODE" = "--omc-skill" ]; then
  install_omc_skill
elif [ "$MODE" = "--claude-md" ]; then
  install_claude_md
elif [ "$MODE" != "auto" ]; then
  echo "Usage: install.sh [--omc-skill|--claude-md]"
  exit 2
elif [ -d "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/plugins" ] || [ -d "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills" ]; then
  install_omc_skill
else
  install_claude_md
fi
