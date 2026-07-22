---
tags:
  - kind/moc
---
# New Source Checklist

The routine for turning a new article / doc / call / deck into vault value. Runs in ~5 minutes; the mining step (3) is where the leverage is. See [[Vault Conventions]] and [[Home]].

## Steps
1. **Create the literature note** in `1-Literature/` (use the *Literature Note* template). Name it after the source.
   - Set `kind/literature` + the right `domain/`.
   - Capture: source link, author/date, **3–5 takeaways in your own words**, and questions it raises.
   - If it's a binary (pdf/html), drop the file in `_attachments/`, set `source:` in frontmatter, and embed with `![[file.pdf]]`.
2. **Ask the mining question:** *"What durable idea does this give me?"*
3. **For each durable idea:**
   - **Already have a permanent note?** → add a line/nuance to it and link back to this source under its **See in**. The note *evolves*.
   - **New idea?** → create an atomic note in `2-Permanent/` (use the *Permanent Note* template), wire **See in** (this source) + **Related** (siblings), and add inline `[[links]]` where it's mentioned elsewhere.
4. **Register** any brand-new permanent note in [[Home]] under the right cluster.
5. **Did it change your view?** Update the relevant permanent note's `## My take` (or start a POV note).

## Guardrail
Raw/long/messy is fine in `1-Literature/`. **Only `2-Permanent/` must be atomic** (one idea, own words, linkable). Don't drop raw artifacts straight into Permanent — mine them.

> Leaning on Claude? Point it at [[Weekly Review]] — it can run steps 1–4 for a batch of sources and validate the graph.
