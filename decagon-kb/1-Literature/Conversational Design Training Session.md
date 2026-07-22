---
tags:
  - kind/literature
  - domain/conversation-design
source: Conversational Design Training Session.pdf
---
# Conversational Design Training Session

Companion note for the internal training deck (37 slides). The PDF is embedded below; this note captures the takeaways and wires them into the network.

## TL;DR
Decagon's methodology for designing agents *before* building them. Core thesis: **"Simple flows win deals"** — an [[AOP]] is only as hard to build as the flow it's built on, so simplify the logic first. The deliverable is the **[[Conversation Design Doc (CDD)]]**, the blueprint that feeds AOP writing.

## Key takeaways
- **Don't just execute the customer's SOP** — "we've deployed 100s of agents; it's our job to show customers how to build *great* agents." Redesign the flow to improve on their SOP.
- **The build lifecycle:** Gather info → [[Conversation Design Doc (CDD)|CDD]] → CDD Review (scored) → AOP Writing → AOP Review (scored). Required for competitive deals + complex AOPs on $1M+ accounts.
- **Five drivers of great design** + five conversation dimensions → see [[Conversation Design Principles]].
- **CDD → AOP:** draft the CDD with Claude from source docs, then transform to an AOP with [[Duet]], test on happy paths, submit to `#conversational-design-requests` for review.
- **Strategic push-back:** lead with your best design, don't anchor on present-state gaps, but read the room on sensitive flows (disputes).

## Embedded source
![[Conversational Design Training Session.pdf]]

## 🔗 Related in this vault
**Concepts introduced here:** [[Conversation Design Doc (CDD)]] · [[Conversation Design Principles]]
**Applies to:** [[AOP]] · [[Duet]] · [[Natural Language vs Black-Box Building]] · [[Deflection]] · [[Guardrails and Guidelines]]
**See it in action:** [[SimplePay Demo Script]] · [[Sutter Health - Decagon Presentation and Demo for Jerry]] · use during [[Demo Prep Skeleton]]
**Foundations:** [[cx-infrastructure-guide]] · [[Voice and Voice Agents - An Illustrated Primer]] · map at [[Home]]

## My take
<!-- Which driver is hardest to get right in a live build? Where would you push back on a customer's SOP? -->
