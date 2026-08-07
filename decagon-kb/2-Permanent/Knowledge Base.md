---
tags:
  - kind/permanent
  - domain/platform
---
# Knowledge Base

The agent's **reference library** — reliable, verified answers pulled from the customer's own docs, not invented by a model. Where the [[AOP]] handles the *flow* of a conversation, the knowledge base grounds the *facts*.

**Why it matters:** Grounding answers in the customer's own knowledge is what lets the agent resolve questions *without escalating* — improving [[Deflection]] without inviting hallucination. In [[SimplePay Demo Script]], the agent knew "a debit card takes 10 business days" because a specific knowledge article said so, and the [[Glass Box]] trace cites exactly which article was used.

**Contrast with the failure mode:** [[cx-infrastructure-guide]] notes that in most orgs knowledge is out of date and hard to search, so agents don't use it. A [[Watchtowers|watchtower]]/[[Duet]] loop can surface gaps ("customers ask about Blue Shield PPO but we have no payer-specific detail") and propose new articles or AOPs.

**See in:** [[SimplePay Demo Script]] (Knowledge building block) · [[Sutter Health - Decagon Presentation and Demo for Jerry]] (knowledge + AOP layering) · [[cx-infrastructure-guide]] (Knowledge Management system)

**Related:** [[Simulations and Evals]] · [[Escalation]] · [[Live Decagon Agents]] (retrieval running in public production — the Ticketmaster line)
