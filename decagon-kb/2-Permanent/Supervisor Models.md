---
tags:
  - kind/permanent
  - domain/platform
---
# Supervisor Models

A series of models that run **on every turn** of a conversation and *gate* the agent's response before it is spoken/sent. Checks include: intent inference, query rewriting, **detect malice**, **degraded output**, and **action hallucination detection**, plus prompt-injection defense.

**The analogy (from [[Sutter Health - Decagon Presentation and Demo for Jerry]]):** *"like if Mike could know what I was going to say and cut me off if I was going to say something stupid, and regenerate my response."*

**Why it matters:** This is the real-time enforcement layer for [[Guardrails and Guidelines]], and Decagon claims to be one of the only vendors doing this *in real time* (not just in [[Simulations and Evals|simulation]] or after-the-fact). It's especially load-bearing in regulated verticals (healthcare, fintech) where an unauthorized promise is a compliance event — and it's the first thing to put in front of a [[Model Risk Review]].

**Where it sits:** part of the [[Multi-Model Cascade]] — small, fast models running in parallel so guardrail enforcement doesn't blow the [[Voice-to-Voice Latency]] budget. Maps to the "content guardrails / async inference" ideas in [[Voice and Voice Agents - An Illustrated Primer]].

**See in:** [[Sutter Health - Decagon Presentation and Demo for Jerry]] · [[SimplePay Demo Script]] (supervisor model per turn) · [[Voice and Voice Agents - An Illustrated Primer]] (§6.3 Content guardrails)

**Related:** [[Watchtowers]] (the post-hoc analog) · [[Glass Box]] · [[Model Risk Review]]
