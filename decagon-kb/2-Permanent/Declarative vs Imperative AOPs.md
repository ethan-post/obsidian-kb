---
tags:
  - kind/permanent
  - domain/platform
---
# Declarative vs Imperative AOPs

The [[AOP]] format has moved from **imperative to declarative** across major versions. **V2 was mostly imperative** — the job of the author was to tell the agent *exactly how* to do what it needed to do. **V4 is declarative** — the author states *what* the agent should accomplish and leaves the *how* to the agent's reasoning.

**Why it matters:** This is the single biggest thing that changes when you write an AOP today, and it's easy to get wrong by importing V2 habits. Writing step-by-step mechanics into a V4 AOP doesn't just add words — it spends context the agent pays for on every turn ([[AOP Section Design]]) and over-constrains reasoning the model would otherwise do well. The imperative instinct is the same instinct that produces rigid decision trees, which is exactly what [[AOP]]s exist to replace.

**Where the imperative style still belongs:** when a path must be *provably* unavailable rather than merely discouraged, that's a [[Coded IFs|coded IF]] — the deterministic escape hatch, and a last resort. Between the two extremes sit [[Guardrails and Guidelines]], which constrain output without scripting the path.

**The through-line:** declarative authoring is what makes [[Natural Language vs Black-Box Building]] more than a marketing line. If a business owner had to specify every branch imperatively, "built by CX, not engineering" would collapse back into programming with extra steps.

**See in:** _(none yet — distilled from a raw ramp capture dated 2026-08-04; add a source when one lands)_

**Related:** [[AOP]] · [[AOP Section Design]] · [[AOP Scoping]] · [[Coded IFs]] · [[Natural Language vs Black-Box Building]]

## My take
<!-- What broke in practice when a V2-style AOP was carried into V4? Worth a concrete example. -->
