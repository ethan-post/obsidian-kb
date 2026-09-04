---
aliases:
  - A2A
  - Agent-to-Agent
tags:
  - kind/permanent
  - domain/platform
---
# Agent-to-Agent Delegation (A2A)

**A Decagon [[AOP]] can hand a decision or an action to *another company's* agent and let the answer drive what happens next.** A2A is a communication protocol for AI agents; in Decagon it is implemented as an ordinary [[Tools and Integrations|tool]]. The chain:

```
Your AOP (@check_eligibility) → Decagon tool (Python) → customer's A2A orchestrator → domain sub-agent → result
```

The tool sends a params object — an intent plus its inputs — as a JSON-RPC call; the orchestrator routes to whichever sub-agent owns that domain; the response comes back into the AOP and *informs how the rest of it executes*.

**The concrete split in the AA build** is the clearest illustration, because both protocols run side by side in one AOP:
- **GraphQL — the data layer.** Typed queries against American's data-orchestration graph returning exactly the fields needed: `get_graphql_access_token`, `get_pnr_data_graphql`, `get_reservation_details`, `proactive_greeting_with_token`. Pattern: request → response (read).
- **A2A — the action layer.** `a2a_orchestrator_check_cancellation_eligibility` and `a2a_orchestrator_execute_cancellation`. Pattern: task delegation (decide / act). Decagon does not decide whether the trip is cancellable or perform the cancellation; American's orchestrator does, and Decagon runs the conversation around it.

**Why it matters:** This is [[AI Layer vs Rip-and-Replace]] holding one tier higher than the thesis was originally argued. The pitch has been "sit above the existing *systems*" — Epic, Genesys, Salesforce. A2A says the same thing about the existing *agents*: a large enterprise that has already built its own orchestrator and domain sub-agents does not have to choose between that investment and Decagon. Decagon becomes the conversational front door and delegates the domain decisions inward. For an enterprise that has spent two years standing up an internal agent platform, that's the difference between a competitive displacement and an additive purchase.

**And the uncomfortable read, worth having an answer ready for:** if the customer's orchestrator makes the decisions and executes the actions, what exactly is Decagon doing? The honest answer is the part that's hard — the conversation: [[Conversation Design Principles|design]], [[Voice-to-Voice Latency|latency]], [[Guardrails and Guidelines|guardrails]], [[Supervisor Models|supervision]], [[Glass Box|traceability]], and iteration speed. That's a strong answer, but it is a *different* answer from "we automate your workflows," and it lands differently with a [[Buyer Personas|technical buyer]] who owns the orchestrator.

**Who this wins:** the enterprise that has already built its own agent platform — which is the same buyer described in [[In-House Build as Competitor]]. A2A is the reframe that turns that buyer from a displacement fight into an additive purchase, and it's why an unprompted "bot to bot" ask in discovery is worth chasing rather than deflecting ([[Vendor Tells in Discovery]]).

**Distinguish from AOP switching.** A single Decagon agent flexing across many AOPs in one conversation is *not* agent-to-agent hand-off — that's intent-selected routing inside one agent ([[AOP]]). A2A is delegation *out* of Decagon to a system Decagon doesn't own. Two different mechanisms, easy to conflate because the word "agent" does double duty.

**See in:** [[AA Flight Cancel — Tools Enablement Workshop]] ("Decagon uses tools to interact with the A2A layer"; "GraphQL and A2A — two protocols behind the cancel-flight tools"; the two A2A tool demos)

**Related:** [[Tools and Integrations]] · [[Decagon Integration Mechanisms]] · [[AI Layer vs Rip-and-Replace]] · [[AOP]] · [[Point Solution vs Platform]] · [[Competitive Landscape]] · [[Integration Debt]] · [[In-House Build as Competitor]] · [[Vendor Tells in Discovery]] · [[Closed-Loop Data as Moat]]

## My take
<!-- Is A2A a moat or a commoditiser? It wins the deal where the customer already has an agent platform,
     but it also makes Decagon replaceable at the conversation layer. Worth a stance. -->
