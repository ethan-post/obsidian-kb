---
tags:
  - kind/permanent
  - domain/platform
---
# Guardrails and Guidelines

"Two sides of the same coin" ([[SimplePay Demo Script]]):

- **Guidelines** shape how the agent *sounds* — brand voice, tone, personality, language/localization. Set before any customer interaction to protect brand and lift [[CX Metrics|CSAT]].
- **Guardrails** are always-on *safety rules*, enforced automatically every conversation (e.g. "never read a card number over voice/chat," "no medical advice," "no financial advice").

**Why it matters:** This is the answer to the [[cx-infrastructure-guide|AI-overlay failure mode]] — general LLMs are good at text, bad at reliability, and make unauthorized commitments (the Gap example). Guardrails let the [[AOP]] and LLM reason freely *inside* explicit bounds.

**How they're enforced:** in real time by [[Supervisor Models]], which gate/regenerate a response before it ever reaches the user. Decagon ships pre-built healthcare guardrails co-developed with flagship payer/provider partners, which customers then fine-tune.

**See in:** [[SimplePay Demo Script]] (Guidelines & Guardrails building block) · [[Sutter Health - Decagon Presentation and Demo for Jerry]] (pre-built healthcare guardrails, "no medical advice")

**Related:** [[Simulations and Evals]] · [[Deflection]] · [[Coded IFs]] (the blunter, deterministic alternative — hides content instead of gating output) · [[Declarative vs Imperative AOPs]] (guardrails constrain output without scripting the path) · [[Model Risk Review]] (guardrails are a primary exhibit in one)
