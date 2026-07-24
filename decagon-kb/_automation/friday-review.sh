#!/bin/bash
# Friday Weekly Review — autonomous cleanup (fully headless via launchd).
#
# Runs the vault's own runbook (_maps/Weekly Review.md) end to end with a headless
# Claude that ACTUALLY makes the changes — processes the fleeting inbox, distills &
# backlinks, MOC upkeep, tag/frontmatter fixes, graph validation — then writes a
# detailed "what I did" report into the vault and commits everything.
#
# Git is the review + rollback mechanism:
#   - a checkpoint commit is made BEFORE the run (clean "before" point)
#   - all changes + the report are committed AFTER (one reviewable diff)
#   - the report ends with copy-paste commands to inspect or revert the whole run
#
# Pipeline:
#   1. git checkpoint (records the pre-run HEAD as the rollback anchor)
#   2. claude -p  -> executes the runbook, applies changes, writes _reviews/Review-<date>.md
#      (falls back to a deterministic prep-only report if Claude is unavailable)
#   3. append review/rollback footer -> git commit -> best-effort push
#   4. terminal-notifier -> deep-links to the report
#
# Everything launchd calls is by ABSOLUTE path (launchd PATH is minimal).
set -uo pipefail
export PATH="/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:${PATH:-}"
export GIT_TERMINAL_PROMPT=0   # never block on a credential prompt (unattended-safe)

VAULT="/Users/ethan/Documents/GitHub/obsidian-kb/decagon-kb"
CLAUDE="/opt/homebrew/bin/claude"
NOTIFIER="/opt/homebrew/bin/terminal-notifier"
cd "$VAULT" || exit 1
DATE="$(date +%F)"
mkdir -p _reviews
LOG="_reviews/.last-run.log"
REPORT="_reviews/Review-$DATE.md"

read -r -d '' RUN_PROMPT <<PROMPT || true
You are running the autonomous weekly Weekly Review on the Obsidian vault at $VAULT
(your current working directory). Follow the runbook "_maps/Weekly Review.md", the
conventions "_maps/Vault Conventions.md", and the structures in "_templates/".

This run is AUTONOMOUS: there is no interactive approval step. Execute the runbook's full
procedure and ACTUALLY apply the changes to the vault. Git is the safety net — everything
you do is committed and reversible by Ethan afterward, so act decisively but conservatively
(prefer the obvious, well-supported change; when a call is genuinely ambiguous, leave the
note as-is and note it in the report rather than guessing).

Apply, in order:
1. Inbox: for every note in "0-Fleeting/" except "About Fleeting Notes.md", decide its fate
   per runbook step 1 — promote to "1-Literature/" (about a source) or "2-Permanent/" (a
   durable idea in Ethan's words), creating the target note from "_templates/" and then
   REMOVING the fleeting note; or delete it if it has served its purpose.
2. Distill & backlink (step 2): keep each note atomic; add "See in" (sources) and "Related"
   (siblings); add inline [[links]] anywhere in the vault that now mentions the concept.
3. MOC upkeep (step 3): register new permanent notes in [[Home]] ("_maps/Home.md"); if a
   "domain/" now exceeds ~15 notes, spin up a domain MOC and link it from Home.
4. Evolve (step 4): promote any substantive "## My take" into its own POV permanent note;
   if a source contradicts an existing note, edit the note.
5. Validate (step 5): run the two audit scripts in the runbook (graph health + tag hygiene).

Then OVERWRITE "$REPORT" with a detailed record titled "# Weekly Review — $DATE (autonomous run)":
- "## Summary" — a bullet for EVERY change you made, with exact paths: notes created /
  promoted / moved / deleted, backlinks added (and in which files), Home/MOC updates,
  and any tag/frontmatter fixes. If you changed nothing, say so plainly.
- "## Graph health (after)" — the output of audit script A.
- "## Tag hygiene (after)" — the output of audit script B.
- "## Judgment calls & left for Ethan" — anything ambiguous you decided and why, and
  anything you deliberately did NOT touch.
Be specific and factual so Ethan can review the diff or roll back. Do NOT run any git
commands — the wrapper handles the commit. Print a one-line summary when finished.
PROMPT

{
echo "===== friday-review (autonomous) $(date) ====="

# 1. rollback anchor: commit any pending work so the run starts from a clean point
git add -A && git commit -q -m "Checkpoint before weekly review — $DATE" && echo "checkpointed" || echo "nothing to checkpoint"
BEFORE="$(git rev-parse HEAD)"
echo "before: $BEFORE"

# 2. autonomous run: Claude executes the runbook + writes the report.
#    On any failure, degrade to the deterministic prep-only report so you still get something.
if [ -x "$CLAUDE" ] && "$CLAUDE" -p "$RUN_PROMPT" --dangerously-skip-permissions; then
  echo "claude autonomous run ok"
else
  echo "claude unavailable/failed (rc=$?) — falling back to prep-only report"
  python3 _automation/weekly_prep.py "$DATE" || echo "prep fallback error"
fi

# 3a. append the review/rollback footer to the report
if [ -f "$REPORT" ]; then
  {
    echo ""
    echo "---"
    echo "## How to review / roll back"
    echo "This run's work is the commit(s) after \`${BEFORE}\`."
    echo '```bash'
    echo "# see everything this run changed:"
    echo "git -C \"$VAULT\" diff ${BEFORE} HEAD"
    echo "# roll the entire run back (safe, creates a revert commit):"
    echo "git -C \"$VAULT\" revert --no-edit ${BEFORE}..HEAD"
    echo '```'
    echo "Or just tweak the notes directly in Obsidian — they are already in the vault."
  } >> "$REPORT"
fi

# 3b. commit applied changes + report (one reviewable diff), then best-effort push
git add -A && git commit -q -m "Weekly review — $DATE (autonomous)" && echo "committed" || echo "nothing to commit"
if git push --quiet 2>>"$LOG"; then
  echo "pushed"
else
  echo "push skipped: local-only (push auth not set up)"
fi

echo "===== done $(date) ====="
} >> "$LOG" 2>&1

# 4. notify — deep-link to newest report. KEEP working: no -sender flag.
NB="$(ls -t "$VAULT/_reviews"/*.md 2>/dev/null | head -1)"
"$NOTIFIER" -title "Decagon Weekly Review" \
  -message "Weekly cleanup done — tap to see what changed" \
  -open "obsidian://open?path=${NB// /%20}"
