---
aliases:
  - Coded IF
tags:
  - kind/permanent
  - domain/platform
---
# Coded IFs

A **coded IF** is a *hiding* mechanism inside an [[AOP]]: it suppresses a section or node from the agent entirely when a condition is true (or isn't met). It is not branching logic the agent reasons over — the content simply isn't there for that conversation.

**Why it matters:** It's the deterministic escape hatch in an otherwise natural-language system, so it's a **heavy-handed, last-resort** tool. Reach for it when a path must be *provably* unavailable to the wrong user — e.g. only United GoldPlus members should be routed to an entitlement-gated tool; everyone else would just error out on that tool call. Everywhere else, prefer instructions the agent can reason about ([[Natural Language vs Black-Box Building]]) — every coded IF is a hard-coded rule someone has to remember later.

**Relationship to the neighbours:**
- Different from [[Guardrails and Guidelines]]: guardrails *gate the output* at runtime via [[Supervisor Models]]; a coded IF gates what the agent can even see.
- Different from [[AOP Section Design]]: section structure is about *when* content loads for performance; a coded IF is about *whether* it exists at all for this user.
- It is the one place the **imperative** style is still correct in a declarative V4 AOP ([[Declarative vs Imperative AOPs]]) — which is exactly why reaching for it too often is a smell.

**See in:** _(none yet — distilled from a raw ramp capture on AOP V4 best practices; add a source when one lands)_

**Related:** [[AOP]] · [[AOP Section Design]] · [[Guardrails and Guidelines]] · [[Tools and Integrations]] · [[Declarative vs Imperative AOPs]]
