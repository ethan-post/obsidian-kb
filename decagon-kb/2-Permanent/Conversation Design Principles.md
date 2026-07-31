---
tags:
  - kind/permanent
  - domain/conversation-design
---
# Conversation Design Principles

What makes a *great* AI-agent conversation ([[Conversational Design Training Session]]). "Users determine how they'll interact with your agent the first time it speaks."

**Five AI conversation dimensions** (the evaluation lenses):
🎧 Comprehension · ⚡ Capability · 💬 Conversationality · 🎵 Voice Quality · ❤️ Empathy.

**Five drivers of success:**
1. **Help users get things done, fast** — build trust early, acknowledge the problem, set expectations, avoid unnecessary disambiguation. (Keep it short; long convos frustrate.)
2. **Know your users** — identify tasks/priorities, top intents, emotional state on entry, device/environment. Anticipate sensitive intents (fraud/disputes).
3. **Sound natural** — no IVR-style option lists; plain, concise, relative language ("tomorrow at 3pm"); confirm only when required.
4. **Recover when things go wrong** — handle corrections, absorb transcription errors and keep moving, always offer an actionable alternative, know when to [[Escalation|escalate]].
5. **Show empathy** — acknowledge emotion *and* explain *why* the agent can't help + offer alternatives; frame the agent as on the user's team.

**Design methods:** [[AOP Section Design|AOP structure]] (task overview, [[Guardrails and Guidelines|guidelines]], [[Tools and Integrations|tool calls]], latency optimization) · Conversationality (natural prompting, empathy) · Maintaining context ([[Omnichannel and User Memory|context memory]], informing instructions).

**The contrarian tactic — push back on the customer:** lead with your best design, don't only mirror present-state constraints, but "read the room" on sensitive flows.

**Why it matters:** these principles are the *quality bar* a [[Conversation Design Doc (CDD)|CDD]] is scored against, and the craft that turns a raw SOP into a high-[[Deflection]] [[AOP]].

**See in:** [[Conversational Design Training Session]] · echoes the human-conversation nuances in [[Voice and Voice Agents - An Illustrated Primer]] (turn-taking, interruptions, transcription errors)

**Related:** [[Conversation Design Doc (CDD)]] · [[AOP]] · [[Cascaded vs Speech-to-Speech]] · [[Intent vs Scenario]]
