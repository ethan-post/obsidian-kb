#!/usr/bin/env python3
"""Deterministic PREP for the Friday weekly review.

Writes _reviews/Review-<date>.md with: graph-health audit, tag-hygiene audit,
orphan permanent notes, and the raw inbox (fleeting notes) awaiting distillation.
This never modifies knowledge notes — it only produces the review report.
The Friday wrapper (friday-review.sh) optionally asks Claude to fill in the
'Proposed disposition' lines afterward.
"""
import re, os, glob, collections, sys, datetime

VAULT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
os.chdir(VAULT)
EXCLUDE = ('_templates/', '_reviews/', '_automation/')
date = sys.argv[1] if len(sys.argv) > 1 else datetime.date.today().isoformat()


def notes():
    for p in glob.glob('**/*.md', recursive=True):
        if '/.obsidian/' in p or p.startswith(EXCLUDE):
            continue
        yield p


# link targets (basename with + without extension) + aliases
targets = set()
for p in glob.glob('**/*', recursive=True):
    if '/.obsidian/' in p or os.path.isdir(p):
        continue
    b = os.path.basename(p)
    targets |= {b, os.path.splitext(b)[0]}
for p in notes():
    m = re.match(r'---\n(.*?)\n---', open(p).read(), re.S)
    if m and 'aliases' in m.group(1):
        for line in m.group(1).split('aliases:', 1)[1].splitlines():
            am = re.match(r'\s*-\s+(.+)', line)
            if am:
                targets.add(am.group(1).strip())
            elif line.strip() and not line.startswith(' '):
                break

inbound = collections.Counter()
dangling = {}
for p in notes():
    t = re.sub(r'`[^`]*`', ' ', open(p).read())
    for lk in re.findall(r'\[\[([^\]]+)\]\]', t):
        nm = lk.split('|')[0].split('#')[0].strip()
        if not nm:
            continue
        if nm not in targets:
            dangling.setdefault(nm, []).append(os.path.basename(p))
        else:
            inbound[nm] += 1
orphans = [os.path.basename(p) for p in notes()
           if os.path.dirname(p) == '2-Permanent'
           and inbound[os.path.splitext(os.path.basename(p))[0]] == 0]

# tag hygiene
KIND = {'kind/permanent', 'kind/literature', 'kind/working', 'kind/fleeting', 'kind/moc'}
DOM = {'domain/platform', 'domain/cx', 'domain/voice', 'domain/conversation-design', 'domain/strategy'}
tagc = collections.Counter()
tagissues = []
for p in notes():
    m = re.match(r'---\n(.*?)\n---', open(p).read(), re.S)
    tags = []
    if m:
        tm = re.search(r'tags:\n((?:\s*-\s+.+\n?)+)', m.group(1))
        if tm:
            tags = [t.strip() for t in re.findall(r'-\s+(.+)', tm.group(1))]
    for t in tags:
        tagc[t] += 1
    kinds = [t for t in tags if t.startswith('kind/')]
    unknown = [t for t in tags if t not in KIND | DOM]
    if len(kinds) != 1 or unknown:
        tagissues.append(os.path.basename(p))

inbox = [p for p in sorted(glob.glob('0-Fleeting/*.md'))
         if os.path.basename(p) != 'About Fleeting Notes.md']

# ---- write report ----
o = [f"# Weekly Review — {date}", "",
     "_Auto-generated PREP by the Friday job (prep-only). Distill interactively per "
     "[[Weekly Review]], then delete or archive this file._", "",
     "## Graph health",
     f"- Dangling links: {dict(dangling) or 'none ✅'}",
     f"- Orphan permanent notes: {orphans or 'none ✅'}",
     f"- Unprocessed fleeting notes: {len(inbox)}", "",
     "## Tag hygiene",
     f"- Counts: {dict(sorted(tagc.items()))}",
     f"- Issues: {tagissues or 'none ✅'}", "",
     "## Inbox — to distill"]
if not inbox:
    o.append("Inbox empty ✅ — nothing to process this week.")
else:
    for p in inbox:
        o += [f"### {os.path.basename(p)}", "```", open(p).read().strip(), "```",
              "**Proposed disposition:** _(pending)_", ""]
o += ["", "## Next action",
      "Open with Claude and run the interactive review to approve/distill, "
      "then delete this report."]
os.makedirs('_reviews', exist_ok=True)
open(f'_reviews/Review-{date}.md', 'w').write("\n".join(o) + "\n")
print(f"wrote _reviews/Review-{date}.md (inbox={len(inbox)}, orphans={len(orphans)}, dangling={len(dangling)})")
