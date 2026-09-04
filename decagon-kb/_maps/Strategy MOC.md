---
tags:
  - kind/moc
---
# Strategy MOC

Map of content for **`domain/strategy`**. Spun up 2026-08-07 because the domain passed ~15 notes in one review (10 → 18) and the flat line in [[Home]] stopped carrying its weight. [[Home]] still links every note; this map gives them a *shape*.

The shape that emerged is a split worth naming: half these notes are **positioning** (what we argue, and against whom) and half are **field motion** (how we actually run a deal). See the note at the bottom — this may eventually want to be two domains.

*Updated 2026-09-04: added section 2b for the [[Decagon Value Framework]] cluster, and the in-house-build thread ([[In-House Build as Competitor]] · [[Closed-Loop Data as Moat]] · [[Vendor Tells in Discovery]]). The domain is now ~23 permanent notes.*

## 1. Positioning — the arguments
- [[AI Layer vs Rip-and-Replace]] — the central architectural thesis: sit above the existing stack.
- [[Point Solution vs Platform]] — the fault line the whole vault runs along; consolidation pressure is the threat.
- [[Natural Language vs Black-Box Building]] — built by CX in plain English, not coded through an SDK. The day-one differentiator.
- [[Open vs Closed Models]] — model choice as a function of use-case maturity; why the cascade is ~90% open weights.
- [[AI Concierge]] — the budget-reframing ambition: one front door for support, outbound, sales and lifecycle, not a support bot.
- [[Closed-Loop Data as Moat]] — if models are commoditised, the asset is proprietary interactions plus outcome signal. Cuts both ways.
- [[AOP Value by Persona]] — one primitive, four pitches; the bridge from [[AOP]] to [[Buyer Personas]].

## 2. The competitive and buying picture
- [[Competitive Landscape]] — Sierra · Epic · Hiro · the customer's own eng team, and the angle for each.
- [[In-House Build as Competitor]] — the competitor that never appears on a slide; the one you can't disqualify.
- [[Buyer Personas]] — the coalition, and each persona's "what's in it for me?"
- [[Head-to-Head Bakeoffs]] — don't run one in production; downselect first or bake off in [[Simulations and Evals|non-prod]].
- [[Vendor Tells in Discovery]] — the buyer's vocabulary names who else is in the room ("bot to bot" → Sierra).

## 2b. The value framework (from [[Decagon Value Framework]])
- [[Value Drivers]] — the four things the buyer is already trying to achieve, defined from their side.
- [[Differentiator Types]] — Unique · Comparative · Holistic, and why five of seven being *Comparative* changes how a deal is run.
- [[Trap-Setting Questions]] — get the buyer to name the capability you're strong at, in their own words.
- [[AI Delivery Model]] — how Decagon engages, graded as a differentiator in its own right.
- [[Enterprise Readiness]] — the posture that decides whether a regulated buyer is *allowed* to buy.
- [[Reference Proof Points]] — the named customer numbers behind all of the above (`3-Working/`).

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
[[Fortune 500 Sierra Implementation Observations]] · [[Hims CEO on Building Clinical AI In-House]] · [[Sutter Health - Decagon Presentation and Demo for Jerry]] · [[Everyone is wrong about open source AI in the enterprise]] · [[Decagon Value Framework]] · [[cx-infrastructure-guide]]

---
> [!question] Possible vocabulary split
> Sections 1–2 are positioning/competition — the original definition of `domain/strategy` in [[Vault Conventions]]. Section 3 is go-to-market execution, which is a different kind of thing that happens to have no home. If field motion keeps growing, propose a `domain/field` in [[Vault Conventions]] and move section 3 across. Not done unilaterally — the controlled vocabulary is yours.

**See also:** [[Home]] · [[Platform MOC]] · [[Vault Conventions]]
