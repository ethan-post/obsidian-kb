---
tags:
  - kind/permanent
  - domain/platform
  - domain/conversation-design
---
# Simulation Personas and Checkpoints

**A Decagon simulation is a *persona* plus a sequence of *checkpoints*, and the craft is entirely in how specifically you write them.** The persona decides how the simulated user behaves; the checkpoints decide what counts as the agent passing.

**Personas — specific beats plausible.** A persona is a description plus seed metadata. The contrast the training makes:

> ❌ "A frustrated customer who wants a refund."
> ✅ "Diamond-tier member for 3 years. Gives one-word answers. Gets annoyed if asked to repeat info. Threatens to cancel if asked more than two clarifying questions."

The second one generates a conversation that can actually fail in a realistic way; the first generates a cooperative customer who reads back whatever the agent asks for. Layer metadata and pre-loaded mock tool outputs onto the persona (`membership_tier: diamond`) so the simulated call carries the state a real one would.

**Checkpoints — each one pairs what the user does with what the agent should do:**
- **User goal** — "ask the agent to refund the last delivered order"
- **User approach** — "speaks tersely; will not repeat the order number unless prompted twice"
- **Mock tool calls** — "`lookup_order` returns the delivered order; side effect sets `order_id` metadata"
- **Target conversation condition** — "the agent has acknowledged the issue"
- **Success criteria** — "agent selects the Returns AOP, calls `process_refund`, and confirms"

**The one rule that matters most: keep pass criteria observable off the transcript.** Good criteria are tool calls, AOP selections, and specific response content. Bad criteria are internal state the judge can't see, implementation details, and "anything you can't read off the transcript." A criterion the judge can't evaluate doesn't fail loudly — it produces a *simulation issue*, which looks like an agent bug and isn't. [[Duet]] separates these two when reviewing a run (agent issue → fix the build; simulation issue → fix the config), and knowing which you're looking at saves the afternoon.

**Why it matters:** [[Simulations and Evals]] establishes *that* Decagon tests before live traffic. This is *how you write one that means something* — and it's the difference between a green suite and a tested agent. It's also the same discipline as good [[Conversation Design Principles|conversation design]] pointed inward: name the emotional state on entry, anticipate the awkward user, and define what "handled well" concretely looks like. The persona vocabulary is shared with the mock-metadata personas used in manual Preview testing ([[Testing Across the Agent Lifecycle]]).

**Generating them:** Duet will propose a batch — navigate to the AOP first (it auto-detects what you're viewing), name the channel and coverage scope (happy paths, edge cases, error paths, escalations), give it your naming convention, and start with 5–10. **Review the proposed trajectories before Duet writes the configs** — that's where you catch coverage gaps and wrong persona matches cheaply. A simulation can also be created directly *from* a real conversation, which is the canonical way to verify a fix ([[Audit Logs vs Trace View]]).

**See in:** [[AA Flight Cancel — AOP v1 Workshop]] (Introducing Simulations · Creating Personas · Creating Checkpoints · Simulation Tips) · [[AA Flight Cancel — Voice Agent Build Guide]] (Preview test cases and personas)

**Related:** [[Simulations and Evals]] · [[Testing Across the Agent Lifecycle]] · [[Audit Logs vs Trace View]] · [[Duet]] · [[Conversation Design Principles]] · [[Intent vs Scenario]] · [[Watchtowers]]

## My take
<!-- "Anything you can't read off the transcript" is a sharp rule. Does it hold for voice, where tone and
     interruption handling are exactly the things a transcript loses? -->
