---
aliases:
  - Section Loading
tags:
  - kind/permanent
  - domain/platform
---
# AOP Section Design

How you break an [[AOP]] into **sections** directly determines agent performance, because in AOP V4 the agent performs *section loading* — every turn it loads all subsequent sections. Section structure is therefore a context-budget decision, not just an organizational one.

**The two-sided guideline:**
- **Not too many sections** — each additional section is per-turn loading cost the agent pays on every message.
- **Not too few sections** — sections are also how you *defer* content: keep what isn't needed early in a conversation hidden until it's relevant.

**Why it matters:** This is the same progressive-disclosure instinct good conversation design uses on the customer, applied to the agent's own context. Get it wrong in either direction and the symptom looks like model quality (slow, distracted, missing an instruction) when the real cause is structure. It's the build-time complement to [[AOP Scoping]]: scoping decides *what belongs in this AOP*, section design decides *how it's laid out inside it*.

**See in:** _(none yet — distilled from a raw ramp capture on AOP V4 best practices; add a source when one lands)_

**Related:** [[AOP]] · [[AOP Scoping]] · [[Coded IFs]] · [[Conversation Design Principles]] · [[Declarative vs Imperative AOPs]] (the same V4 context budget, spent on *how* instead of *what*)
