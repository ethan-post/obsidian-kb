---
aliases:
  - Agent Operating Procedure
  - Automated Operation Program
tags:
  - kind/permanent
  - domain/platform
---
# AOP — Agent Operating Procedure

The core Decagon primitive. An AOP is the AI-agent equivalent of a human **SOP**: a procedure written in **plain natural language** that lets the agent *reason, infer, and respond* while still following the steps you defined — instead of a rigid IVR or decision tree that breaks the moment a customer goes off-script.

**Why it matters:** The AOP is what makes Decagon buildable by business users (Ops managers, CX leads) rather than engineers. You literally copy-paste your existing human SOP docs in and hill-climb from there. This is the mechanism behind [[Natural Language vs Black-Box Building]] — the durable wedge against SDK-based competitors.

**Key properties observed in the sources:**
- Selected *dynamically* at runtime via intent detection (see [[Multi-Model Cascade]] and [[Supervisor Models]]).
- A single agent flexes across many AOPs in one conversation (scheduling → password reset) — it is *not* agent-to-agent hand-off.
- AOPs call [[Tools and Integrations]] and are backed by the [[Knowledge Base]].
- Bounded by [[Guardrails and Guidelines]].
- Built and iterated with [[Duet]]; validated with [[Simulations and Evals]].
- **Internally structured as sections**, which the agent loads per turn — see [[AOP Section Design]] — with [[Coded IFs]] as the last-resort mechanism for hiding one outright.
- **Scoped per intent cluster**, not per sub-intent — see [[AOP Scoping]].
- **Authored declaratively as of V4** — state *what* the agent should accomplish, not *how* — see [[Declarative vs Imperative AOPs]]. V2-era imperative habits are the most common way to write a bad V4 AOP.

**See in:** [[SimplePay Demo Script]] (AOP building block) · [[Sutter Health - Decagon Presentation and Demo for Jerry]] (plain-English outbound procedure) · [[cx-infrastructure-guide]] (glossary definition)

**Related:** [[Deflection]] · [[Glass Box]] · [[Omnichannel and User Memory]] · [[Intent vs Scenario]] · [[AOP Scoping]] · [[AOP Section Design]] · [[Coded IFs]] · [[Declarative vs Imperative AOPs]]

## My Take
- **Execs/Risk:** "Your procedure on day one. No black-box. Fully auditable."
- **Ops/CX:** "The workflow template the agent flexes through dynamically — not a rigid script."
- **Eng:** "A shared runtime abstraction. One agent, many AOPs. Intent-selected, shared guardrails/knowledge/tools."
- **Compliance:** "The control surface. Plain English. Supervisor enforces guardrails around it. Glass Box logs everything."