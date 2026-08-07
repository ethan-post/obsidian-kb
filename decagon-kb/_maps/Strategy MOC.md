---
tags:
  - kind/moc
---
# Strategy MOC

Map of content for **`domain/strategy`**. Spun up 2026-08-07 because the domain passed ~15 notes in one review (10 → 18) and the flat line in [[Home]] stopped carrying its weight. [[Home]] still links every note; this map gives them a *shape*.

The shape that emerged is a split worth naming: half these notes are **positioning** (what we argue, and against whom) and half are **field motion** (how we actually run a deal). See the note at the bottom — this may eventually want to be two domains.

## 1. Positioning — the arguments
- [[AI Layer vs Rip-and-Replace]] — the central architectural thesis: sit above the existing stack.
- [[Point Solution vs Platform]] — the fault line the whole vault runs along; consolidation pressure is the threat.
- [[Natural Language vs Black-Box Building]] — built by CX in plain English, not coded through an SDK. The day-one differentiator.
- [[Open vs Closed Models]] — model choice as a function of use-case maturity; why the cascade is ~90% open weights.

## 2. The competitive and buying picture
- [[Competitive Landscape]] — Sierra · Epic · Hiro, and the angle for each.
- [[Buyer Personas]] — the coalition, and each persona's "what's in it for me?"
- [[Head-to-Head Bakeoffs]] — don't run one in production; downselect first or bake off in [[Simulations and Evals|non-prod]].

## 3. Field motion — how a deal actually runs
- [[Iterate-Live Demo]] — the payload is speed to iteration; solicit criticism and fix it in the room.
- [[Hands-On Product Access]] — their hands on a *customized* agent, not just ours.
- [[Workshop Menu]] — a taxonomy of workshop types (discovery · solutioning · enablement) with real playbooks behind each.
- [[Customer Readiness as Rate Limiter]] — readiness gates the pilot, not our build speed; the seven pitfalls.
- [[Model Risk Review]] — a mandatory gate in regulated deals; SEs should own the proactive framing.

## 4. Where strategy meets the stack
- [[Integration Debt]] — the wedge underneath [[AI Layer vs Rip-and-Replace]] (`domain/cx` + `domain/strategy`).
- [[IVR Integration Patterns]] — how we deploy on top of an existing IVR/CCaaS stack. Still an open `3-Working/` item.

## Open work
- [[Field Enablement Asks]] — Nico's four asks: champion program · published R&R split · tier-1 references · standard pricing guidance.
- [[Live Decagon Agents]] — running roster of publicly reachable production agents (Ticketmaster so far).

## Sources this domain leans on
[[Fortune 500 Sierra Implementation Observations]] · [[Sutter Health - Decagon Presentation and Demo for Jerry]] · [[Everyone is wrong about open source AI in the enterprise]] · [[cx-infrastructure-guide]]

---
> [!question] Possible vocabulary split
> Sections 1–2 are positioning/competition — the original definition of `domain/strategy` in [[Vault Conventions]]. Section 3 is go-to-market execution, which is a different kind of thing that happens to have no home. If field motion keeps growing, propose a `domain/field` in [[Vault Conventions]] and move section 3 across. Not done unilaterally — the controlled vocabulary is yours.

**See also:** [[Home]] · [[Platform MOC]] · [[Vault Conventions]]
