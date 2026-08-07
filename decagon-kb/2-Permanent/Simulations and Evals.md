---
tags:
  - kind/permanent
  - domain/platform
  - domain/voice
---
# Simulations and Evals

Testing **before** a conversation reaches live traffic. Decagon generates **bot-to-bot simulations** (a synthetic patient/customer agent talks to your agent, in full voice), with defined checkpoints, scripted probes ("my heart hurts"), and pass/fail assertions.

**Key mechanics:**
- **Golden set** of simulations that must pass before promoting from staging → production.
- **Versioning + traffic split:** branch the agent, run unit-test-style ground-truth checks, then route 5–10% of live traffic to a new version to measure real [[Deflection]]/[[CX Metrics|CSAT]] lift before full rollout.
- Regression suite so new versions don't break old flows.

**Why it matters:** [[Voice and Voice Agents - An Illustrated Primer]] §8 argues voice evals are *fundamentally different from software unit tests* — conversations are multi-turn, non-deterministic, and fail in fuzzy ways. Jerry probed the limit in [[Sutter Health - Decagon Presentation and Demo for Jerry|Sutter]]: simulations test *workflow-following* well, but garbled audio / accents / noise are handled by the core agent (interruption handling, [[Cascaded vs Speech-to-Speech|TTS]]), not the sim.

**See in:** [[SimplePay Demo Script]] (Simulations, versioning, traffic split) · [[Sutter Health - Decagon Presentation and Demo for Jerry]] (Duet simulations, golden set) · [[Voice and Voice Agents - An Illustrated Primer]] (§8 Voice AI Evals)

**Related:** [[Watchtowers]] (the runtime/after analog) · [[Duet]] · [[Head-to-Head Bakeoffs]] (the honest venue for a vendor comparison — non-prod, golden set, pass/fail) · [[Model Risk Review]]
