---
tags:
  - kind/working
  - domain/platform
  - domain/strategy
---
# IVR Integration Patterns

> **Open work item — not a POV yet.** Promoted out of `0-Fleeting/` to keep it alive in the graph. The three asks below are Ethan's, verbatim in substance; nothing here is a stance Claude invented. Fill it in, then promote the durable parts to `2-Permanent/`.

**The gap:** how we integrate with a customer's *existing* telephony/legacy stack comes up constantly — IVR most of all — and I don't have a developed perspective on it yet.

## What I need
1. **An opinion** — which integration patterns I actually see in the field, and which one typically makes the most sense.
2. **Customer examples** — ideally one per pattern, so the opinion has proof behind it.
3. **A diagnostic mental model** — read a customer's archetype and recommend the right deployment pattern for them.

## What the vault already gives me to build on
- **Where the IVR sits in the stack:** system #1 of the six in [[Customer Service Infrastructure]] — Genesys, NICE, Avaya doing IVR/chatbot triage into an agent queue. Same layer in [[CX Reference Architecture]] (CCaaS: Genesys, NICE, Amazon Connect, Five9). [[cx-infrastructure-guide]] is blunt about the pain: *"IVRs frustrate customers, chatbots are hit-or-miss."*
- **The connection mechanics** (the "how," already answered): [[Decagon Integration Mechanisms]] — prebuilt OAuth connectors, MCP, custom Python tools, automations, frontend-request proxying, inbound webhooks.
- **The positioning frame** (the "why this way"): [[AI Layer vs Rip-and-Replace]] — sit above legacy *and* modern; the logistics customer running Genesys on-prem + RingCentral, with Decagon on top of both, is the closest thing the vault has to a worked pattern example.
- **The pattern taxonomy to steal from:** the four integration patterns in [[Integration Debt]] (fragmented → unidirectional → hub-and-spoke → bidirectional real-time) plus the "we need 4 months to expose a patient API" timing argument.
- **The archetype axis for the mental model:** [[CX Maturity Curve]] stage + which of the six systems they own — that's already the discovery map, so the diagnostic probably hangs off it rather than being invented fresh.
- **Design constraint, once a pattern is chosen:** [[Conversation Design Principles]] #3 — sounding natural means *not* reproducing IVR-style option lists; and voice deployments inherit [[Voice-to-Voice Latency]] / [[Cascaded vs Speech-to-Speech]].

## Open questions
- Front-door vs fallback: does Decagon answer first and hand off to the IVR, or does the IVR route to Decagon as one more queue? What decides?
- SIP/carrier-level termination vs sitting behind the existing CCaaS — what does each cost the customer in time and in [[Integration Debt]]?
- Which pattern preserves context on [[Escalation]] (the [[Omnichannel and User Memory]] problem) and which re-asks everything?

---
## 🔗 Related in this vault
- Concepts: [[Decagon Integration Mechanisms]] · [[Integration Debt]] · [[AI Layer vs Rip-and-Replace]] · [[Customer Service Infrastructure]] · [[Tools and Integrations]]
- Sources to mine: [[cx-infrastructure-guide]] · [[CX Reference Architecture]] · [[Sutter Health - Decagon Presentation and Demo for Jerry]]
- Sibling work items: [[Field Enablement Asks]] · [[Live Decagon Agents]]
- Where to run the discovery for ask 3: the **Technical Systems Exploration** session in [[Workshop Menu]]
- Full map: [[Home]] · [[Platform MOC]] · [[Strategy MOC]]
