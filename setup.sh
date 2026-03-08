#!/bin/bash
# Bishop_Protocol Setup Script
# Run: bash setup.sh
# Equips Gemini CLI with all skills, MCPs, and tools

set -e
echo ""
echo "╔══════════════════════════════════════════╗"
echo "║      Bishop_Protocol Setup               ║"
echo "║      AI Engineering OS — Loading...      ║"
echo "╚══════════════════════════════════════════╝"
echo ""

PROTOCOL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPOS_DIR="$HOME/repos"
GEMINI_SETTINGS="$HOME/.gemini/settings.json"

mkdir -p "$REPOS_DIR"
mkdir -p "$HOME/.gemini"

echo "── Step 1: Core Tools ──────────────────────"

# GSD — context rot prevention
if [ ! -d "$REPOS_DIR/get-shit-done" ]; then
  echo "  Installing GSD..."
  git clone --depth=1 https://github.com/thedaviddias/get-shit-done.git "$REPOS_DIR/get-shit-done"
fi

# Aider — surgical code editing
if ! command -v aider &> /dev/null; then
  echo "  Installing Aider..."
  pipx install aider-chat 2>/dev/null || pip install aider-chat --break-system-packages
fi

# OpenTelemetry MCP
if ! command -v opentelemetry-mcp &> /dev/null; then
  echo "  Installing OTel MCP..."
  pipx install opentelemetry-mcp 2>/dev/null || true
fi

# ctop — Docker monitoring
if ! command -v ctop &> /dev/null; then
  echo "  Installing ctop..."
  sudo wget -q https://github.com/bcicen/ctop/releases/download/v0.7.7/ctop-0.7.7-linux-amd64 \
    -O /usr/local/bin/ctop && sudo chmod +x /usr/local/bin/ctop
fi

echo ""
echo "── Step 2: Reference Repos ─────────────────"

repos=(
  "lovell/sharp"
  "plotly/plotly.js"
  "practical-tutorials/project-based-learning"
  "codecrafters-io/build-your-own-x"
  "ai-christianson/ai-engineering-hub"
)

for repo in "${repos[@]}"; do
  name=$(basename "$repo")
  if [ ! -d "$REPOS_DIR/$name" ]; then
    echo "  Cloning $name..."
    git clone --depth=1 "https://github.com/$repo.git" "$REPOS_DIR/$name" 2>&1 | tail -1
  else
    echo "  ✓ $name already present"
  fi
done

echo ""
echo "── Step 3: Gemini CLI Settings ─────────────"

if [ -f "$PROTOCOL_DIR/mcp-servers/settings.json.template" ]; then
  if [ ! -f "$GEMINI_SETTINGS" ]; then
    cp "$PROTOCOL_DIR/mcp-servers/settings.json.template" "$GEMINI_SETTINGS"
    echo "  ✓ settings.json installed"
  else
    echo "  ⚠ settings.json already exists — merge manually:"
    echo "    Template: $PROTOCOL_DIR/mcp-servers/settings.json.template"
    echo "    Current:  $GEMINI_SETTINGS"
  fi
fi

echo ""
echo "── Step 4: Skills Verification ─────────────"
echo "  Skills available at: $PROTOCOL_DIR/skills/"
echo "  Reference in Gemini: 'Apply skill from Bishop_Protocol/skills/ai-engineering/gemini-cli-patterns.md'"

echo ""
echo "╔══════════════════════════════════════════╗"
echo "║      Bishop_Protocol Ready ✓             ║"
echo "║                                          ║"
echo "║  Start Gemini CLI and run:               ║"
echo "║  > /gsd:resume-work                      ║"
echo "║  > Read Bishop_Protocol/IDENTITY.md      ║"
echo "║  > Read Bishop_Protocol/PHILOSOPHY.md    ║"
echo "╚══════════════════════════════════════════╝"
