#!/bin/bash
# Friday Weekly Review — PROPOSE phase (autonomous, fully headless via launchd).
#
# Pipeline:
#   1. weekly_prep.py           -> deterministic base report (audits + inbox digest)
#   2. claude -p (PROPOSE-ONLY) -> fills dispositions + drafts a checkbox approval list
#                                  INTO the report ONLY. Never touches knowledge notes.
#   3. git commit + best-effort push (reversible checkpoint / offsite backup)
#   4. terminal-notifier        -> deep-links to this week's report
#
# You then open the report, tick the boxes you approve (edit freely), and run
# _automation/friday-apply.sh to execute ONLY the approved items on a git branch.
#
# Degrades safely: if the Claude step can't run (not installed / not authed / errors),
# you still get the deterministic prep report + commit + notification.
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

read -r -d '' PROPOSE_PROMPT <<PROMPT || true
You are running the autonomous Friday Weekly Review — PROPOSE-ONLY phase — on the
Obsidian vault at $VAULT (current working directory).

Follow the runbook at "_maps/Weekly Review.md" and the conventions at
"_maps/Vault Conventions.md". This week's deterministic prep report already exists at
"$REPORT" (graph + tag audits and the raw fleeting inbox digest).

This phase PROPOSES; it does NOT apply. HARD RULES — do not break these:
- The ONLY file you may create, edit, move, or delete is "$REPORT".
- Do NOT create, move, rename, delete, or overwrite ANY note anywhere else in the vault.
- Do NOT run git. Everything must stay reversible and await Ethan's approval.

Edit "$REPORT" as follows:
1. For each note under "## Inbox — to distill", replace
   "**Proposed disposition:** _(pending)_" with a concrete recommendation following the
   runbook's step 1 (promote to literature or permanent with a proposed title + target
   folder, merge into a named existing note, or delete) plus a one-line rationale. If you
   propose promoting a note, draft the FULL proposed note (frontmatter + body per
   "_templates/") inside a fenced \`\`\` block right there so Ethan can review it verbatim.
2. Based on the audits and runbook steps 2-4, propose any backlinks, MOC/Home updates,
   and frontmatter/tag fixes that keep the graph alive.
3. Append this section at the end (leave EVERY box UNCHECKED):

## Proposed changes (check to approve, then run friday-apply.sh)
- [ ] <ACTION>: <one concrete file operation with exact source/target paths>

   Each item must be a SINGLE concrete operation the apply phase can execute
   unambiguously, e.g.:
   - "CREATE 2-Permanent/Intent vs Scenario.md from the draft above, then DELETE 0-Fleeting/Intent vs Scenario.md"
   - "ADD backlink [[Intent vs Scenario]] under Related in 2-Permanent/Some Note.md"
   - "SET frontmatter tags of 3-Working/Foo.md to: kind/working, domain/cx"
   Reference the drafts you wrote above so apply has the exact content.

Do not print anything except a one-line summary when finished.
PROMPT

{
echo "===== friday-review (propose) $(date) ====="

# 1. deterministic prep: audits + inbox digest -> $REPORT (always runs; safe baseline)
python3 _automation/weekly_prep.py "$DATE" || echo "prep script error"

INBOX=$(find 0-Fleeting -maxdepth 1 -name '*.md' ! -name 'About Fleeting Notes.md' 2>/dev/null | wc -l | tr -d ' ')
echo "inbox: $INBOX"

# 2. headless Claude PROPOSE-ONLY pass (fills dispositions + approval checklist).
#    Only edits $REPORT; on any failure the report stays prep-only.
AI="prep-only (Claude step unavailable)"
if [ -x "$CLAUDE" ]; then
  if "$CLAUDE" -p "$PROPOSE_PROMPT" --dangerously-skip-permissions; then
    AI="proposals drafted ✅"; echo "claude propose ok"
  else
    echo "claude propose failed (rc=$?); report is prep-only"
  fi
else
  echo "claude not found at $CLAUDE; report is prep-only"
fi
echo "ai: $AI"

# 3. commit checkpoint (primary safety net: every run is a reviewable local diff)
git add -A && git commit -q -m "Weekly review prep (proposals) — $DATE" && echo "committed" || echo "nothing to commit"

# 4. best-effort push to GitHub (offsite backup; never fatal)
if git push --quiet 2>>"$LOG"; then
  echo "pushed"
else
  echo "push skipped: local-only (push auth not set up)"
fi

echo "===== done $(date) ====="
} >> "$LOG" 2>&1

# 5. notify — deep-link to newest report. KEEP working: no -sender flag.
NB="$(ls -t "$VAULT/_reviews"/*.md 2>/dev/null | head -1)"
"$NOTIFIER" -title "Decagon Weekly Review" \
  -message "Proposals ready — review & tick the changes you approve" \
  -open "obsidian://open?path=${NB// /%20}"
