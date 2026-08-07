---
tags:
  - kind/moc
---
# 🧠 Decagon KB — Home

The index for my SE ramp knowledge base. **Folders track a note's processing stage, not its topic** — topic lives in `[[links]]`, tags, and this map. Open the graph view to see the network. Rules of the road: [[Vault Conventions]].

## Folder structure (the flow)
- **`0-Fleeting/`** — inbox for quick captures (meeting thoughts, questions). Process → delete.
- **`1-Literature/`** — notes on sources I've consumed (docs, transcripts, decks) + the raw sources.
- **`2-Permanent/`** — atomic, self-contained ideas in my own words (the slip-box). *This is where the thinking lives.*
- **`3-Working/`** — deliverables & templates (demo scripts, prep skeletons).
- `_attachments/` (binaries) · `_maps/` (this index).

## Literature & working notes
- 📘 **Reference** — [[cx-infrastructure-guide]] · [[CX Reference Architecture]] (guide v2 + reference architecture) · [[Voice and Voice Agents - An Illustrated Primer]] · [[Decagon Docs — Integrations & Auth]]
- 🎓 **Training / best practice** — [[Conversational Design Training Session]] (CDD methodology)
- 🎬 **Demos & artifacts** — [[SimplePay Demo Script]] (SimplePay cooking-show demo script) · [[Sutter Health - Decagon Presentation and Demo for Jerry]] (live healthcare demo) · [[Demo Prep Skeleton]] (demo-prep skeleton — stub) · [[Live Decagon Agents]] (roster of publicly reachable production agents)
- 🚧 **Open work** — [[IVR Integration Patterns]] (how we deploy on top of an existing IVR/CCaaS stack — needs your POV, examples, and a diagnostic) · [[Field Enablement Asks]] (Nico's four asks — champion program, R&R split, tier-1 references, pricing guidance)
- 🥊 **Competition** — [[Fortune 500 Sierra Implementation Observations]]
- 📰 **Industry POV** — [[Everyone is wrong about open source AI in the enterprise]] (Jesse Zhang on open vs closed model spend)

## Permanent notes (Concepts)

**Decagon platform mechanics** — now mapped in 🧱 [[Platform MOC]] *(the domain passed ~15 notes)*
[[AOP]] · [[Declarative vs Imperative AOPs]] · [[AOP Scoping]] · [[AOP Section Design]] · [[Coded IFs]] · [[Tools and Integrations]] · [[Decagon Integration Mechanisms]] · [[Knowledge Base]] · [[Guardrails and Guidelines]] · [[Supervisor Models]] · [[Multi-Model Cascade]] · [[Duet]] · [[Simulations and Evals]] · [[Watchtowers]] · [[Glass Box]]

**Conversation design**
[[Conversation Design Doc (CDD)]] · [[Conversation Design Principles]] · [[Intent vs Scenario]]

**CX domain**
[[Deflection]] · [[Escalation]] · [[CX Maturity Curve]] · [[CX Metrics]] · [[CSAT as Leading and Lagging Indicator]] · [[Omnichannel and User Memory]] · [[Customer Service Infrastructure]] · [[Integration Debt]]

**Strategy & positioning** — now mapped in 🎯 [[Strategy MOC]] *(the domain passed ~15 notes this week)*
*The arguments:* [[AI Layer vs Rip-and-Replace]] · [[Point Solution vs Platform]] · [[Natural Language vs Black-Box Building]] · [[Open vs Closed Models]] · [[Competitive Landscape]] · [[Buyer Personas]]
*Field motion (how a deal actually runs):* [[Iterate-Live Demo]] · [[Hands-On Product Access]] · [[Workshop Menu]] · [[Customer Readiness as Rate Limiter]] · [[Head-to-Head Bakeoffs]] · [[Model Risk Review]]

**Voice technology**
[[Voice-to-Voice Latency]] · [[Cascaded vs Speech-to-Speech]]

## Workflow (fleeting → literature → permanent)
1. **Capture** a raw thought in `0-Fleeting/` — don't polish it.
2. **New source?** Make a note in `1-Literature/` (summarize in your own words) and link the concepts it touches.
3. **Distill** durable ideas into `2-Permanent/` — atomic, self-contained, linked. Each permanent note ends with **See in** (sources) + **Related** (siblings): that's the "neural network."
4. **Develop a POV** under the `## My take` heading in any note — when a take grows legs, promote it to its own permanent note and link back here.
5. **Process the inbox** regularly: every fleeting note should become a literature/permanent note or be deleted.

## Maps of content
- 🧱 [[Platform MOC]] — the `domain/platform` notes, arranged by what they do (runtime · build craft · safety · observability · models)
- 🎯 [[Strategy MOC]] — the `domain/strategy` notes, split into *positioning* (what we argue) and *field motion* (how a deal actually runs)

## Operating the vault
- 📐 [[Vault Conventions]] — folders, naming, links, tags (the rules)
- ➕ [[New Source Checklist]] — turn a new article/doc/call into notes
- 🔁 [[Weekly Review]] — the Claude-run runbook to process the inbox, backlink, and validate the graph
- 🧩 Templates live in `_templates/` (core Templates plugin → *Insert template*): Permanent, Literature, Fleeting.

**Split:** I write raw thoughts → `0-Fleeting/` and finished framing → `2-Permanent/`; Claude handles distillation, backlinking, and graph upkeep during the [[Weekly Review]].

> [!done] Recently completed
> - ✅ **2026-08-07 review:** inbox emptied (8 notes). Seven permanent notes added — [[Declarative vs Imperative AOPs]] plus a field-motion cluster: [[Iterate-Live Demo]], [[Hands-On Product Access]], [[Workshop Menu]], [[Customer Readiness as Rate Limiter]], [[Head-to-Head Bakeoffs]], [[Model Risk Review]]. Two work items parked: [[Field Enablement Asks]], [[Live Decagon Agents]]. 🎯 [[Strategy MOC]] spun up — and it raises a vocabulary question worth your call (see the callout at the bottom of that map).
> - ✅ **2026-07-31 review:** inbox emptied — [[AOP Scoping]], [[AOP Section Design]], [[Coded IFs]] (from the AOP V4 capture) and [[CSAT as Leading and Lagging Indicator]] added; [[IVR Integration Patterns]] parked in `3-Working/`; [[Platform MOC]] spun up. Also distilled [[Open vs Closed Models]] out of the open-source piece and wired that source into the graph.
> - ✅ Reorganized into stage-based folders (`0-Fleeting` / `1-Literature` / `2-Permanent` / `3-Working` + `_attachments` / `_maps`). Old topical folders removed; all links intact.
> - ✅ Renamed `Demo Cert.md` → **SimplePay Demo Script**, `Ship Ideas.md` → **Demo Prep Skeleton**.
> - ✅ Folded in the PDF (via [[Conversational Design Training Session]]) and HTML (via [[CX Reference Architecture]]). Concept nodes added: [[Conversation Design Doc (CDD)]], [[Conversation Design Principles]], [[Integration Debt]].

> [!note] Backlog
> - **Decide whether field motion deserves its own `domain/`.** Six of this week's notes are go-to-market execution filed under `domain/strategy` because there's nowhere else. See the callout in [[Strategy MOC]]; the vocabulary is yours to extend in [[Vault Conventions]].
> - **Turn the `## My take` placeholders into real permanent notes** — that's where your POV (and the second-brain payoff) lives.
> - `Demo Prep Skeleton` is still a stub — flesh out each section (use [[Conversation Design Doc (CDD)]] during scoping).
> - `Demo Cert` as a *concept* (the three-pillar demo-cert framing) is only implied inside [[SimplePay Demo Script]] — promote to its own permanent note if you formalize the cert.
