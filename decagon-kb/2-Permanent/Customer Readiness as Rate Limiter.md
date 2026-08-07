---
tags:
  - kind/permanent
  - domain/strategy
---
# Customer Readiness as Rate Limiter

**Customer readiness is the rate limiter on a production pilot, not our build speed.** Decagon's build velocity is the thing we sell ([[Natural Language vs Black-Box Building]]), but it is almost never what determines whether a pilot lands on time. The gating factors sit on the customer side, and they are predictable enough to diagnose up front.

**The common pitfalls, in the order they bite:**
1. **Weak demo follow-through** — not following a demo with the right level of context and next steps. (No need to give it all away if a shorter path would work.)
2. **Live parallel bakeoffs** — see [[Head-to-Head Bakeoffs]].
3. **Hidden blockers** — surface late and throw the timeline.
4. **Bad assumptions** — the build proceeds on them until something breaks.
5. **Scope changes** — rework for both customer and vendor.
6. **Three kinds of gaps:** gaps in **people** stall decisions · gaps in **knowledge** stall design · gaps in **technical prerequisites** stall go-live.
7. **No dedicated AI program lead** — *no deal worth scoping.* The hardest qualifier on the list.

**Why it matters:** Every item above is diagnosable during discovery, which turns a delivery risk into a qualification question. The people/knowledge/technical split maps onto things the vault already has instruments for: the technical-prereq gap is [[Integration Debt]] (*"even if Decagon ships in 5 weeks, we take 4 months to expose a patient API"*); the knowledge gap is what a [[Conversation Design Doc (CDD)]] forces into the open before a build starts; the readiness stage overall is a [[CX Maturity Curve]] read. A structured discovery session ([[Workshop Menu]]) is the mechanism for finding these before, not after, a timeline is committed. In regulated deals, add [[Model Risk Review]] to the list of things that stall go-live.

**See in:** _(none yet — distilled from a raw ramp capture on production pilot guidelines dated 2026-08-04; add a source when one lands)_

**Related:** [[Head-to-Head Bakeoffs]] · [[Workshop Menu]] · [[CX Maturity Curve]] · [[Integration Debt]] · [[Conversation Design Doc (CDD)]] · [[Model Risk Review]] · [[Buyer Personas]]

## My take
<!-- "No dedicated AI program lead, no deal worth scoping" is a strong stance — is it a hard rule or a discount factor? -->
