#!/bin/bash
# Friday Weekly Review — APPLY phase (on-demand; run after you approve proposals).
#
# Reads a review report, and has Claude execute ONLY the approved (checked) items in its
# "## Proposed changes" section — on a fresh git branch so it is fully reversible.
#
# Usage:
#   bash _automation/friday-apply.sh                 # newest _reviews/Review-*.md
#   bash _automation/friday-apply.sh _reviews/Review-2026-07-24.md
#
# Approve a proposal by changing "- [ ]" to "- [x]" in the report before running.
# Applied items are marked "(applied <date>)" so re-running won't repeat them.
set -uo pipefail
export PATH="/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:${PATH:-}"
export GIT_TERMINAL_PROMPT=0

VAULT="/Users/ethan/Documents/GitHub/obsidian-kb/decagon-kb"
CLAUDE="/opt/homebrew/bin/claude"
NOTIFIER="/opt/homebrew/bin/terminal-notifier"
cd "$VAULT" || exit 1
LOG="_reviews/.apply.log"
DATE="$(date +%F)"

# --- resolve report ----------------------------------------------------------
REPORT="${1:-$(ls -t _reviews/Review-*.md 2>/dev/null | head -1)}"
if [ -z "$REPORT" ] || [ ! -f "$REPORT" ]; then
  echo "No review report found (looked for _reviews/Review-*.md)." >&2
  exit 1
fi

# --- guard: need at least one approved item that isn't already applied -------
if ! grep -E '^- \[x\]' "$REPORT" | grep -qv 'applied'; then
  echo "No unapplied approved (- [x]) items in $REPORT — nothing to apply."
  "$NOTIFIER" -title "Decagon Weekly Review" \
    -message "Nothing to apply — no approved items in $(basename "$REPORT")" >/dev/null 2>&1 || true
  exit 0
fi

if [ ! -x "$CLAUDE" ]; then
  echo "claude not found at $CLAUDE — cannot apply." >&2
  exit 1
fi

BRANCH="review/apply-$DATE"

read -r -d '' APPLY_PROMPT <<PROMPT || true
You are running the APPLY phase of the Friday Weekly Review on the Obsidian vault at
$VAULT (current working directory). Follow "_maps/Weekly Review.md" and "_templates/".

Open "$REPORT". In its "## Proposed changes" section, execute ONLY the items whose
checkbox is CHECKED — lines starting with "- [x]" — and that are NOT already marked
"(applied ...)". Skip every unchecked "- [ ]" item and every already-applied item.

For each item you apply, perform the EXACT file operation described (create/move/rewrite/
delete notes, add backlinks, fix frontmatter/tags), using the drafts written earlier in
the report as the content source. Honor the vault conventions and templates.

After successfully applying an item, edit its line in "$REPORT" to append "  (applied $DATE)"
so it will not be repeated on a future run. Do NOT run git — the wrapper handles commits.

When finished, print a short summary: what you applied and what you skipped.
PROMPT

{
echo "===== friday-apply $(date) — $REPORT ====="

# safety: checkpoint any pending work, then apply on a fresh branch (fully reversible)
git add -A && git commit -q -m "Checkpoint before applying review — $DATE" && echo "checkpointed" || echo "nothing to checkpoint"
git checkout -B "$BRANCH" && echo "on branch $BRANCH"

if "$CLAUDE" -p "$APPLY_PROMPT" --dangerously-skip-permissions; then
  echo "claude apply ok"
else
  echo "claude apply failed (rc=$?)"
fi

git add -A && git commit -q -m "Applied approved review changes — $DATE" && echo "committed" || echo "nothing applied"
echo "===== done $(date) ====="
} >> "$LOG" 2>&1

# notify + print how to review/merge/discard
NB="$REPORT"
"$NOTIFIER" -title "Decagon Weekly Review" \
  -message "Approved changes applied on $BRANCH — review the diff" \
  -open "obsidian://open?path=${NB// /%20}" >/dev/null 2>&1 || true

cat <<EOF
Applied approved items on branch: $BRANCH
  Review:  git -C "$VAULT" diff main..$BRANCH
  Merge:   git -C "$VAULT" checkout main && git -C "$VAULT" merge --no-ff $BRANCH
  Discard: git -C "$VAULT" checkout main && git -C "$VAULT" branch -D $BRANCH
Log: $VAULT/$LOG
EOF
