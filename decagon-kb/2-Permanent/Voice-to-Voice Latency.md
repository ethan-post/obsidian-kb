---
tags:
  - kind/permanent
  - domain/voice
---
# Voice-to-Voice Latency

The defining constraint of voice AI. Humans expect ~500ms responses in conversation; **1,500ms voice-to-voice is the target ceiling** ([[Voice and Voice Agents - An Illustrated Primer]]). Everything else in the voice stack is a trade-off against this budget.

**Key facts from the primer:**
- Measure *voice-to-voice* (mic → speaker), not server-side inference time — providers routinely quote the flattering number.
- A typical round-trip breaks down to ~1,200ms across mic capture, encoding, network, transcription/endpointing (~300ms), LLM TTFT (~650ms), TTS TTFB, decode, playout.
- Rule of thumb: LLM TTFT ≤ 600ms is fast enough. **Reasoning models are usually too slow** (you need first *non-thinking* token < 700ms).
- Network routing matters: edge + private backbone can save 100ms+; you "can't cheat the speed of light."

**Why it matters here:** this is *why* [[Multi-Model Cascade]] exists — fast fine-tuned SLMs for intent so [[Supervisor Models]] and guardrails don't blow the budget. Decagon told Sutter latency "roughly halved" via decagon labs. Jerry's latency/responsiveness questions ([[Sutter Health - Decagon Presentation and Demo for Jerry]]) map straight onto this section.

**See in:** [[Voice and Voice Agents - An Illustrated Primer]] (§5.1, §5.2, §5.7) · [[Sutter Health - Decagon Presentation and Demo for Jerry]]

**Related:** [[Cascaded vs Speech-to-Speech]] · [[Multi-Model Cascade]]
