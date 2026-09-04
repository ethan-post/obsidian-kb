---
tags:
  - kind/permanent
  - domain/strategy
---
# AI Layer vs Rip-and-Replace

Decagon's central architectural thesis: sit as an **AI/agent layer *above* the existing stack** — legacy *and* modern — instead of forcing a rip-and-replace of Epic, Salesforce, Genesys, etc.

**The proof point ([[Sutter Health - Decagon Presentation and Demo for Jerry]]):** a logistics customer runs Genesys (on-prem) on one side and RingCentral on the other; both vendors pitch their own agentic AI. Decagon sits on top of *both*, no infra change required. Fast to deploy, no long-term technical debt locking you in.

**Why it matters:** This reframes the buy. The competition isn't only other AI vendors — it's the *source system's own roadmap* (Epic's "AI Factory"). Jerry's whole internal battle is *"why not just wait for Epic?"* The answer lives in [[Point Solution vs Platform]] and speed/quality: superior capability now vs a lesser capability in the same procurement time.

**The counter-risk ([[cx-infrastructure-guide]]):** a naive AI *overlay* (general LLM wrapped around your systems) fails — hallucination, no business logic, unauthorized promises. Decagon's differentiator is that its layer carries [[AOP]]s, [[Tools and Integrations]], and [[Guardrails and Guidelines]], not just a model.

**See in:** [[Sutter Health - Decagon Presentation and Demo for Jerry]] · [[cx-infrastructure-guide]] (AI Overlay attempt) · [[Fortune 500 Sierra Implementation Observations]] (consolidation pressure)

**Related:** [[Decagon Integration Mechanisms]] · [[Point Solution vs Platform]] · [[Competitive Landscape]] · [[Agent-to-Agent Delegation]] (the same thesis one tier up — sit above the customer's *agents*, not just their systems) · [[In-House Build as Competitor]]
