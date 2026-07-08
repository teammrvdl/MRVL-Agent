#!/usr/bin/env bash
set -e

# Brand Building Course — Installer
# Copies skills + SOPs into Claude Code, starts a local dashboard, opens the browser.

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
SKILLS_SRC="$SCRIPT_DIR/skills"
SOPS_SRC="$SCRIPT_DIR/sops"
PROMPTS_SRC="$SCRIPT_DIR/prompts"
SKILLS_DEST="$HOME/.claude/commands/brand"
SOPS_DEST="$SKILLS_DEST/sops"
PROMPTS_DEST="$SKILLS_DEST/prompts"
PROGRESS_DIR="$HOME/.brand-building-course"
PROGRESS_FILE="$PROGRESS_DIR/progress.json"
DASHBOARD_PORT=8766

echo ""
echo "=========================================="
echo "  Brand Building Course — Installer"
echo "  by Lio The AI Operator"
echo "=========================================="
echo ""

# 1. Check prerequisites
if [ ! -d "$SKILLS_SRC" ]; then
  echo "ERROR: skills folder not found at $SKILLS_SRC"
  echo "Run this script from inside the unpacked course folder."
  exit 1
fi

if ! command -v python3 &> /dev/null; then
  echo "ERROR: python3 not found. Install Python 3 via brew or python.org"
  exit 1
fi

# 2. Install skills
echo "[1/5] Installing skills into $SKILLS_DEST ..."
mkdir -p "$SKILLS_DEST"
cp "$SKILLS_SRC"/*.md "$SKILLS_DEST/"
SKILL_COUNT=$(ls -1 "$SKILLS_DEST"/*.md 2>/dev/null | wc -l | tr -d ' ')
echo "      $SKILL_COUNT skill files installed"

# 3. Install SOP workflows + prompt library (referenced by lessons 1, 2 & 4)
echo "[2/5] Installing workflow SOPs + prompt library ..."
mkdir -p "$SOPS_DEST" "$PROMPTS_DEST"
cp "$SOPS_SRC"/*.md "$SOPS_DEST/" 2>/dev/null || true
cp "$PROMPTS_SRC"/*.md "$PROMPTS_DEST/" 2>/dev/null || true
SOP_COUNT=$(ls -1 "$SOPS_DEST"/*.md 2>/dev/null | wc -l | tr -d ' ')
PROMPT_COUNT=$(ls -1 "$PROMPTS_DEST"/*.md 2>/dev/null | wc -l | tr -d ' ')
echo "      $SOP_COUNT SOP files + $PROMPT_COUNT prompt files installed"

# 4. Setup progress dir
echo "[3/5] Creating progress folder in $PROGRESS_DIR ..."
mkdir -p "$PROGRESS_DIR"
if [ ! -f "$PROGRESS_FILE" ]; then
  cat > "$PROGRESS_FILE" <<EOF
{
  "current_lesson": null,
  "current_step": 0,
  "total_steps": 0,
  "completed_lessons": [],
  "started_at": null,
  "last_updated": null
}
EOF
  echo "      progress.json created (empty)"
else
  echo "      progress.json already exists (kept)"
fi

# 5. Symlink progress.json next to the dashboard so it can fetch it
ln -sf "$PROGRESS_FILE" "$SCRIPT_DIR/progress.json"
echo "[4/5] Dashboard linked to progress.json"

# 6. Start dashboard server in background
echo "[5/5] Starting dashboard server on port $DASHBOARD_PORT ..."
lsof -ti:$DASHBOARD_PORT | xargs kill -9 2>/dev/null || true
cd "$SCRIPT_DIR"
nohup python3 -m http.server $DASHBOARD_PORT > /tmp/brand-building-course.log 2>&1 &
SERVER_PID=$!
sleep 1
echo "      server running (PID $SERVER_PID, log: /tmp/brand-building-course.log)"

# 7. Open browser
DASHBOARD_URL="http://localhost:$DASHBOARD_PORT/dashboard.html"
echo ""
echo "=========================================="
echo "  Setup complete!"
echo "=========================================="
echo ""
echo "  Dashboard: $DASHBOARD_URL"
echo ""
echo "  Then, in a NEW empty folder for your brand, open Claude Code and run:"
echo "    /brand:00-intro"
echo ""
echo "  Stop the dashboard server:"
echo "    kill $SERVER_PID"
echo ""

if command -v open &> /dev/null; then
  open "$DASHBOARD_URL"
elif command -v xdg-open &> /dev/null; then
  xdg-open "$DASHBOARD_URL"
elif command -v wslview &> /dev/null; then
  wslview "$DASHBOARD_URL"
else
  echo "  (couldn't open the browser automatically — paste the URL yourself)"
fi

echo ""
echo "Enjoy the course! — Lio"
echo ""
