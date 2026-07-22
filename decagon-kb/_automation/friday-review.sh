#!/bin/bash
# Friday weekly-review PREP (prep-only, fully deterministic) — triggered by launchd.
# Produces _reviews/Review-<date>.md (graph + tag audits, inbox digest, orphans),
# commits a checkpoint, and fires a macOS notification.
# It does NOT edit knowledge notes and runs NO agent — proposed dispositions are
# filled by you + Claude during the interactive review.
set -uo pipefail
export PATH="/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:${PATH:-}"

VAULT="/Users/ethan/Documents/GitHub/obsidian-kb/decagon-kb"
cd "$VAULT" || exit 1
DATE="$(date +%F)"
mkdir -p _reviews
LOG="_reviews/.last-run.log"

{
echo "===== friday-review $(date) ====="

# deterministic prep: audits + inbox digest + orphans -> _reviews/Review-<date>.md
python3 _automation/weekly_prep.py "$DATE" || echo "prep script error"

INBOX=$(find 0-Fleeting -maxdepth 1 -name '*.md' ! -name 'About Fleeting Notes.md' 2>/dev/null | wc -l | tr -d ' ')
echo "inbox: $INBOX"

# commit checkpoint (safety net: every run is a reviewable diff)
git add -A && git commit -q -m "Weekly review prep — $DATE" && echo "committed" || echo "nothing to commit"

# notify
osascript -e "display notification \"Review-$DATE ready — ${INBOX} note(s) to distill\" with title \"Decagon KB · Weekly Review\"" >/dev/null 2>&1 || true

echo "===== done $(date) ====="
} >> "$LOG" 2>&1
