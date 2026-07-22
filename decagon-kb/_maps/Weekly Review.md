---
tags:
  - kind/moc
---
# Weekly Review

The vault's own operating procedure — a runbook for keeping the graph alive. Designed to be **executed by Claude** with Ethan spot-checking. ~15 min.

**Division of labor**
- **Ethan writes:** raw stream-of-consciousness → `0-Fleeting/`, and occasional finished **permanent framing** (his POV/stance) → `2-Permanent/`.
- **Claude does:** distillation, backlinking, MOC upkeep, and graph validation (this runbook).

---

## ▶️ Paste to Claude to kick off
```
Run the Weekly Review on my vault at
/Users/ethan/Documents/GitHub/obsidian-kb/decagon-kb
following _maps/Weekly Review.md. Process 0-Fleeting/, propose the
literature/permanent notes + backlinks before writing, then run the
audit scripts and report graph health. Conventions: _maps/Vault Conventions.md.
```

## Procedure (Claude follows this)

**1. Process the inbox.** For every note in `0-Fleeting/` *except* `About Fleeting Notes.md`:
- Decide its fate: **literature** (about a source), **permanent** (a durable idea in Ethan's words), or **delete** (served its purpose).
- Draft the target note(s) using the `_templates/` structure. **Propose to Ethan before creating**, then move/rewrite and remove the fleeting note. Empty inbox = done.

**2. Distill & backlink.** For each new/edited permanent note:
- Ensure it's atomic (one idea; split if it fails the "and" test).
- Add **See in** (sources) + **Related** (siblings), and add inline `[[links]]` anywhere in the vault that now mentions this concept (this is the "keep the graph alive" step).

**3. MOC upkeep.** Register new permanent notes in [[Home]]. When a `domain/` exceeds ~15 notes, spin up a domain MOC (e.g. `Voice MOC`) and link it from Home.

**4. Evolve, don't ossify.** Promote any substantive `## My take` into its own POV permanent note. If a source contradicts an existing note, **edit the note** (optionally add `— Updated {{date}}: …`).

**5. Validate & report.** Run the two scripts below. Report: dangling links, tag issues, orphans (permanent notes nothing links to), and any unprocessed fleeting notes.

---

## 🔧 Audit scripts (Claude runs these)

**A. Graph health — dangling links + orphans + unprocessed inbox**
```bash
cd "/Users/ethan/Documents/GitHub/obsidian-kb/decagon-kb" && python3 - <<'PY'
import re, os, glob, collections
def notes():
    for p in glob.glob('**/*.md', recursive=True):
        if '/.obsidian/' in p or p.startswith(('_templates/','_reviews/','_automation/')): continue
        yield p
# targets (basename w/ + w/o ext) + aliases
targets=set()
for p in glob.glob('**/*', recursive=True):
    if '/.obsidian/' in p or os.path.isdir(p): continue
    b=os.path.basename(p); targets|={b, os.path.splitext(b)[0]}
inbound=collections.Counter(); dangling={}
for p in notes():
    t=re.sub(r'`[^`]*`',' ',open(p).read())
    for lk in re.findall(r'\[\[([^\]]+)\]\]', t):
        nm=lk.split('|')[0].split('#')[0].strip()
        if not nm: continue
        if nm not in targets: dangling.setdefault(nm,[]).append(os.path.basename(p))
        else: inbound[nm]+=1
orphans=[p for p in notes()
         if os.path.dirname(p)=='2-Permanent'
         and inbound[os.path.splitext(os.path.basename(p))[0]]==0]
fleeting=[p for p in glob.glob('0-Fleeting/*.md') if os.path.basename(p)!='About Fleeting Notes.md']
print("DANGLING LINKS:", dict(dangling) or "none")
print("ORPHAN permanent notes (no inbound links):", [os.path.basename(x) for x in orphans] or "none")
print("UNPROCESSED fleeting notes:", [os.path.basename(x) for x in fleeting] or "none (inbox empty ✅)")
PY
```

**B. Tag hygiene — exactly one `kind/`, only known `domain/`**
```bash
cd "/Users/ethan/Documents/GitHub/obsidian-kb/decagon-kb" && python3 - <<'PY'
import re, glob, collections
KIND={'kind/permanent','kind/literature','kind/working','kind/fleeting','kind/moc'}
DOM={'domain/platform','domain/cx','domain/voice','domain/conversation-design','domain/strategy'}
c=collections.Counter(); issues=[]
for p in glob.glob('**/*.md', recursive=True):
    if '/.obsidian/' in p or p.startswith('_templates/'): continue
    m=re.match(r'---\n(.*?)\n---', open(p).read(), re.S)
    tags=[]
    if m:
        tm=re.search(r'tags:\n((?:\s*-\s+.+\n?)+)', m.group(1))
        if tm: tags=[t.strip() for t in re.findall(r'-\s+(.+)', tm.group(1))]
    for t in tags: c[t]+=1
    kinds=[t for t in tags if t.startswith('kind/')]
    unknown=[t for t in tags if t not in KIND|DOM]
    if len(kinds)!=1 or unknown: issues.append((p, tags))
print("tag counts:", dict(sorted(c.items())))
print("tag issues:", issues or "none ✅")
PY
```

> New domain? Add it to the `DOM` set here **and** in [[Vault Conventions]] before using it — keeps the vocabulary controlled.

---

## Automated Friday prep (launchd)
A macOS **launchd** agent runs a **deterministic, prep-only** job every **Friday 09:00** (`com.ethan.decagon-weekly-review`). It does *not* run an agent or edit knowledge notes.

**What it does:** `_automation/weekly_prep.py` writes `_reviews/Review-<date>.md` (graph + tag audits, orphans, and the full inbox digest with `Proposed disposition: (pending)` lines) → `git commit` checkpoint → macOS notification. You then open the report and run **this interactive review** to fill the dispositions and distill.

**Files:** `_automation/friday-review.sh` (wrapper) · `_automation/weekly_prep.py` (report generator) · `_automation/com.ethan.decagon-weekly-review.plist` (tracked copy; live copy in `~/Library/LaunchAgents/`). Logs: `_reviews/.last-run.log`, `_reviews/.launchd.*.log`.

**Operate it:**
```bash
# run it now (manual test)
bash "/Users/ethan/Documents/GitHub/obsidian-kb/decagon-kb/_automation/friday-review.sh"
# change the time: edit Hour/Minute (and Weekday 5=Fri) in the live plist, then:
launchctl unload ~/Library/LaunchAgents/com.ethan.decagon-weekly-review.plist
launchctl load  -w ~/Library/LaunchAgents/com.ethan.decagon-weekly-review.plist
# disable entirely:
launchctl unload ~/Library/LaunchAgents/com.ethan.decagon-weekly-review.plist
```
> Requirement: the Mac must be **awake** at the scheduled time (launchd runs a missed job on next wake). The job commits locally **and best-effort pushes to GitHub** (offsite backup). Push is non-fatal — if auth isn't set up it logs `local-only` and moves on.

**One-time push auth** (git CLI has no stored GitHub credential yet). Do one of:
- `brew install gh && gh auth login && gh auth setup-git` *(cleanest)*, or
- create a GitHub **Personal Access Token** (repo scope) and run `git push` once, entering your username + the PAT as the password — the repo-local `osxkeychain` helper stores it thereafter.
Until then the Friday commit still runs (your safety net); only the push no-ops.

> [!tip] Optional: auto-drafted proposals
> If you'd rather the dispositions be pre-filled *before* you sit down, the wrapper can call a headless Claude to draft them — but that requires running an unattended agent with its approval gate disabled (`--dangerously-skip-permissions`). It's **off by default** for safety; ask to enable it and authorize that explicitly.

## Appendix — optional live queries (require the Dataview plugin, not currently installed)
```dataview
LIST FROM "0-Fleeting" WHERE file.name != "About Fleeting Notes"
```
```dataview
LIST WHERE length(file.inlinks) = 0 AND contains(file.folder, "2-Permanent")
```
