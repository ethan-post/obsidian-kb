---
tags:
  - kind/permanent
  - domain/platform
  - domain/voice
---
# Multi-Model Cascade

Decagon does not use one big model. It runs a **cascade**: fast fine-tuned **small language models** (e.g. Qwen) for intent detection and query rewriting in milliseconds, then a mix of larger models (GPT + open-source like GLM) for response generation, with [[Supervisor Models]] gating each turn.

**Why it matters:** This is the architectural expression of the central voice constraint — [[Voice-to-Voice Latency]]. You cannot afford a slow model for every step, so you decompose the loop and use the cheapest-fastest model that's good enough at each stage. Decagon says latency roughly halved and ~80% of models are now built/fine-tuned in-house (decagon labs), and they constantly "red-team" models to find the most performant/cost-effective per stage. Customers can opt in/out of specific models (e.g. US-only) or plug in their own.

**Ties directly to the primer:** [[Voice and Voice Agents - An Illustrated Primer]] §6 "Using multiple AI models" — fine-tuned models, async inference, content guardrails, and "towards self-improving systems" describe exactly this pattern from the vendor-neutral side.

**See in:** [[Sutter Health - Decagon Presentation and Demo for Jerry]] (model cascade, Qwen/GLM, fine-tuning) · [[Voice and Voice Agents - An Illustrated Primer]] · [[Fortune 500 Sierra Implementation Observations]] (the "little moat in pure voice" counter-argument)

**Related:** [[Cascaded vs Speech-to-Speech]] · [[Point Solution vs Platform]] · [[Open vs Closed Models]] (*why* the cascade is mostly open-weights: small + fine-tunable isn't sold by the frontier labs)
