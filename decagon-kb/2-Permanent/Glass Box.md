---
tags:
  - kind/permanent
  - domain/platform
---
# Glass Box (Trace View)

Decagon's positioning as a **glass box, not a black box**: visibility not just into *what* the agent did but *why*. Every conversation is logged across modalities with a forensic, message-level trace.

**What the trace shows ([[SimplePay Demo Script]] / [[Sutter Health - Decagon Presentation and Demo for Jerry]]):**
- Which [[AOP]] was selected and the *rationale* for selecting it.
- Where in the AOP the agent is — steps completed, current, next.
- Every [[Tools and Integrations|tool]] call with exact inputs/outputs.
- Which [[Knowledge Base]] article answered a given question.
- The full prompt and the [[Multi-Model Cascade|models]] called at each turn.

**Why it matters:** Directly answers the buyer pain of *"escalations spiked and I can't find the root cause"* ([[Escalation]]). It's also the engineering trust-builder — "glass-box visibility" is one of the three demo-cert pillars ([[SimplePay Demo Script]]). Contrast the [[Point Solution vs Platform|"black box / code-through-an-SDK"]] experience Decagon attributes to competitors.

**See in:** [[SimplePay Demo Script]] (Trace View) · [[Sutter Health - Decagon Presentation and Demo for Jerry]] (forensic per-message detail, audit log)

**Related:** [[Watchtowers]] · [[Supervisor Models]] · [[Duet]] · [[Model Risk Review]] (auditability is what a reviewer actually wants to see) · [[Closed-Loop Data as Moat]] (knowing *why* a turn happened is what makes a failure fixable rather than just counted)
