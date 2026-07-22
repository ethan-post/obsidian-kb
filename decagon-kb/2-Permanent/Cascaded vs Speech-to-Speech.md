---
tags:
  - kind/permanent
  - domain/voice
---
# Cascaded vs Speech-to-Speech

Two architectures for a voice agent ([[Voice and Voice Agents - An Illustrated Primer]] §5.2.3):

- **Cascaded (multi-model):** STT → LLM → TTS as separate stages. Today's production default. Maximum control over context, transcription, and per-stage model choice — i.e. the [[Multi-Model Cascade]].
- **Speech-to-speech:** one model takes audio in, emits audio out (OpenAI gpt-realtime, Gemini Live). Sounds most natural, potentially lower latency, better at mixed-language input — but follows instructions / calls tools *less* reliably, is more expensive (3–5× GPT-4.1), gives weaker transcription, and its APIs are inflexible for the context manipulation enterprise agents need.

**The takeaway:** for reliable, auditable, tool-calling enterprise agents, **cascaded still wins** — better instruction-following, better [[Glass Box|transcripts for compliance/evals]], per-stage optimization. Speech-to-speech is a preview of the future, strongest today for language-learning / natural-conversation use cases.

**Why it matters here:** Jerry asked exactly this — *"are you text-to-speech, or directly speech-to-speech?"* ([[Sutter Health - Decagon Presentation and Demo for Jerry]]). Decagon's cascaded approach is what enables the [[Supervisor Models]], glass-box tracing, and model opt-in/out that a regulated buyer needs.

**See in:** [[Voice and Voice Agents - An Illustrated Primer]] (§5.2.3, §5.4, §5.5) · [[Sutter Health - Decagon Presentation and Demo for Jerry]]

**Related:** [[Voice-to-Voice Latency]] · [[Multi-Model Cascade]] · [[Simulations and Evals]]
