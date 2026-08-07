---
tags:
  - kind/permanent
  - domain/cx
  - domain/strategy
---
# Integration Debt

The accumulation of point-to-point connections, manual workarounds, and fragmented data that older CX infrastructure carries. It makes adding a new tool or channel expensive — *"adding SMS/WhatsApp means integrating 5+ existing systems"* ([[CX Reference Architecture]]).

**The four integration patterns** (worst → best):
1. **Fragmented / siloed** (most common reality) — systems don't talk; agents copy data by hand.
2. **Unidirectional** (most common working pattern) — data eventually flows one way, often batched/lossy.
3. **Hub-and-spoke** (growing) — one system (usually CRM) is the hub; others connect via API/webhook.
4. **Bidirectional real-time** (enterprise goal, rarely achieved) — CRM is source of truth, near-zero latency.

**Why it matters — it's a wedge, not just a pain:** integration debt is exactly what Decagon's [[AI Layer vs Rip-and-Replace|AI-layer]] pitch dissolves — sit above both legacy and modern stacks, no rip-and-replace. It's also the *time* argument at Sutter: "even if Decagon ships in 5 weeks, we take 4 months to expose a patient API" — so the buyer weighs new integration debt vs waiting for [[Competitive Landscape|Epic]]. In [[cx-infrastructure-guide]] it's a headline reason prospects finally call ("felt the cost of integration debt").

**See in:** [[CX Reference Architecture]] (integration patterns, the ⚠️ callout) · [[cx-infrastructure-guide]] · [[Sutter Health - Decagon Presentation and Demo for Jerry]]

**Related:** [[Decagon Integration Mechanisms]] · [[AI Layer vs Rip-and-Replace]] · [[Customer Service Infrastructure]] · [[Point Solution vs Platform]] · [[IVR Integration Patterns]] · [[Customer Readiness as Rate Limiter]] (integration debt is the "technical prerequisites" gap that stalls go-live) · [[Workshop Menu]]
