---
tags:
  - kind/permanent
  - domain/platform
  - domain/conversation-design
---
# AOP Scoping

Where to draw the boundary *between* [[AOP]]s: if two things are the **same intent — or highly connected intents — keep them in one AOP.** Splitting a sub-intent into its own AOP and switching into it adds complexity without buying anything.

**Why it matters:** AOP switching is a runtime decision the agent has to get right, so every extra boundary is another place to be wrong. A tightly coupled intent cluster held in one AOP keeps the reasoning local; the same cluster spread across three AOPs turns a design problem into a routing problem. This is the practical rule that keeps [[Intent vs Scenario]] honest: scenarios are variations *within* an intent and belong inside the AOP, not behind a hand-off to another one.

**The corollary:** the boundary that *should* absorb sub-intent variation is the section, not the AOP — see [[AOP Section Design]]. Reserve a separate AOP for a genuinely separate intent (scheduling vs password reset), which the single agent already flexes across in one conversation.

**See in:** _(none yet — distilled from a raw ramp capture on AOP V4 best practices; add a source when one lands)_

**Related:** [[AOP]] · [[AOP Section Design]] · [[Intent vs Scenario]] · [[Conversation Design Doc (CDD)]] · [[Declarative vs Imperative AOPs]]
