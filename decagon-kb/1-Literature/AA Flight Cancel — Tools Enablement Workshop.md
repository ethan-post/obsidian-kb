---
tags:
  - kind/literature
  - domain/platform
source: 260707 AA Tools Enablement Workshop.pptx.pdf
---
# AA Flight Cancel — Tools Enablement Workshop

Companion note for the **Workshop 2** deck (American Airlines, 2026-07-07, 23 slides): the "pillars of tool building at Decagon," followed by the concrete tool chain behind the Flight Cancel AOP. The clearest first-party explanation of what a Decagon tool actually *is* that the vault holds.

## TL;DR
A tool is a **custom action an AOP calls by name**: the AOP node calls it, the tool takes typed inputs, runs Python, and returns outputs to the AOP. Because it's just Python, the protocol is whatever Python can speak — REST, SOAP, GraphQL, MCP, or **A2A**. In the AA build, GraphQL is the *data* layer (authenticate, pull reservation details) and A2A is the *action* layer (check eligibility, execute the cancellation), delegating both to American's own orchestrator agent.

## Key takeaways
- **Tools are protocol-flexible, and that's the answer to "do you support X?"** A coded tool is Python (`resp = requests.post(url, json=query, headers=auth)`), so: REST via `requests`/`httpx` · SOAP by posting the XML envelope · GraphQL by posting a query · MCP by connecting a server (its tools sync in as `mcp_` tools) · A2A by calling another agent's orchestrator endpoint from tool code. Legacy SOAP is not an exception case — it's a line of Python. Folded into [[Tools and Integrations]].
- **Two use cases, not one.** *Connection to external systems* (fetch/send data, write to systems of record — `get_reservation_details`, `cancel_pnr_graphql`) and *perform tasks* (business logic, parsing, calculation — `extract_dob_and_pnr`, `collect_pnr`, `extract_is_traveler`). The second category is the one people miss: a "tool" that never leaves the platform.
- **Variables are the tool's inputs, and their *source* decides whether an LLM is involved.** A **conversation** variable has an LLM read the whole transcript and extract a value from the variable's description (`extract_dob_and_pnr`). A **metadata** variable is pulled straight from conversation metadata with no model in the loop (`record_locator ← metadata.pnr`). Choosing metadata where you can is a determinism and latency decision, not a style one.
- **A2A puts Decagon on top of the customer's own agent layer.** AOP uses `@check_eligibility` → Decagon Python tool sends a params object (intent + inputs) → the customer's A2A orchestrator routes to a domain sub-agent → the result comes back and *informs how the rest of the AOP executes*. Distilled as [[Agent-to-Agent Delegation]]; this is [[AI Layer vs Rip-and-Replace]] holding at the agent tier, not just the system tier.
- **Tool builds start from the PRD.** The PRD carries a *Tool / API Requirements* table (API · tool name · inputs · outputs) and Duet cross-checks it against the instance, folding the needed tools into its build plan. See [[PRD as AOP Input]].
- **Tips and pitfalls for building tools with Duet:** front-load endpoints and where inputs come from before Duet asks · specify what to hand downstream via metadata or the tool response · ask *"how would I use this in an AOP?"* and Duet shows the exact wiring in your existing syntax. Avoid a "deep dive with no scope," and avoid overloading the context window — extract only what's required.
- **Start from a template, not a blank tool.** Named templates exist for API call (reservation lookup / cancellation), send outbound message, extract to metadata.
- **Reuse across workspaces is offered but not automatic.** Duet will ask whether to leverage a tool that already exists elsewhere — only when outcomes match. The deck warns explicitly: separate tools exist for *reaccommodation* vs *cancellation* eligibility, so know which tool points at which API.

## Questions this raises
- The shared dependencies slide notes `access_token` is "never used in mock mode, since API calls are skipped." How faithful is mock mode, and what class of bug can only appear once tools go live? (Workshop 3 exists precisely to swap mock tools for live ones.)
- If the customer already runs an A2A orchestrator with domain sub-agents, how much of the reasoning is really Decagon's? Worth having a crisp answer — it's the flattering version *and* the commoditising version of the same architecture.
- Tool code execution times out at 60 seconds and outputs truncate at 2000 tokens. Where do those ceilings actually bite in a voice flow, given the [[Voice-to-Voice Latency]] budget?

## Embedded source
![[260707 AA Tools Enablement Workshop.pptx.pdf]]

## 🔗 Related in this vault
**Concepts introduced here:** [[Agent-to-Agent Delegation]] · [[PRD as AOP Input]]
**Concepts this deepens:** [[Tools and Integrations]] (protocol flexibility, the two tool types, variable sources) · [[Decagon Integration Mechanisms]] · [[Duet]] · [[AOP]]
**Sibling sources:** [[AA Flight Cancel — Voice Agent Build Guide]] · [[AA Flight Cancel — AOP v1 Workshop]]
**Positioning it feeds:** [[AI Layer vs Rip-and-Replace]] · [[Natural Language vs Black-Box Building]]
**See also:** [[Home]] · [[Platform MOC]]

## My take
<!-- "A tool is Python, so the protocol is whatever Python speaks" is the cleanest answer you have to the
     integrations objection. Is the A2A story an asset or a risk in a deal where the customer has its own agents? -->
