---
tags:
  - kind/literature
  - domain/platform
  - domain/voice
source: 260707 AA AOP v1 Workshop.pptx.pdf
---
# AA Flight Cancel — AOP v1 Workshop

Companion note for the **Workshop 3** deck (American Airlines, 2026-07-08, 39 slides): taking the Flight Cancel agent from **v0 (mock shell) to v1 (live tools + real test coverage)**, then testing, debugging and simulating it. Also carries the vault's first first-party account of **AOP V4 vs V2**.

## TL;DR
v0 → v1 means swapping mock tools for the real A2A tools and layering in the functionality the customer's own test cases demanded (out-of-scope third-party bookings, refund-amount guardrails, read-back confirmation before an irreversible action). Then the testing toolkit: Preview for manual one-offs, **Simulations** for scale, audit logs / trace view / Duet & Agent Workbench for debugging. Ends with the AOP V4 roadmap — and the fact that V4 is **chat-only today**.

## Key takeaways
- **Testing has two modes and a rule for choosing.** Preview = real-time manual interaction with mock metadata; Simulations = generated multi-turn conversations at scale, persona- and intent-based. The deck maps situation → instrument: *updating the agent* → Preview or sims for instant feedback · *AOP just completed* → sims to pressure-test branching and entry conditions · *verifying a fix* → build a sim **from the problematic conversation** and run it 5–10× to confirm the fix holds · *guarding against regressions* → a **golden test set**. Distilled as [[Testing Across the Agent Lifecycle]].
- **A simulation is a persona plus checkpoints.** Persona = description + metadata shaping how the simulated user behaves; the deck contrasts a useless persona ("a frustrated customer who wants a refund") with a usable one ("Diamond-tier member for 3 years · gives one-word answers · gets annoyed if asked to repeat info · threatens to cancel if asked more than two clarifying questions"). Checkpoints pair user goal · user approach · mock tool calls · target conversation condition · success criteria. See [[Simulation Personas and Checkpoints]].
- **Keep pass criteria observable off the transcript** — tool calls, AOP selections, specific response content. Avoid internal state the judge can't see, implementation details, "anything you can't read off the transcript." This is the sharpest craft rule in the deck.
- **Three debugging instruments, three altitudes.** Audit logs (*what*: which AOP, which tools, which metadata) → trace view (*why*: node-by-node execution with model rationales — "why did this condition evaluate false? why did we block at this Wait Until?") → Duet for conversation-level and **Agent Workbench** for message-level ("why did we select this AOP?"). See [[Audit Logs vs Trace View]].
- **The City-and-Date Readback case study is the whole loop in one page.** Symptom: the agent read the literal words "departure city… arrival city… departure date" instead of substituting values. Diagnosis: trace view showed the text node referenced variable names in a way the model read as literal text; Duet independently confirmed `get_reservation_details` had returned the correct data. Fix: rewrite the text node with an explicit instruction ("You MUST say the actual city names and date — never say the literal words 'departure city'…"). Validation: create a simulation from that conversation, add an assertion on the problematic message, re-run at scale → 5/5.
- **Duet distinguishes agent issues from simulation issues** when reviewing results — fix the build vs fix the config — and recommends the smallest change for each. A genuinely useful distinction when a suite goes red.
- **AOP V4 vs V2, stated plainly.** V2: mixture of nodes and natural language, must follow syntax rules · re-evaluates top-down each turn · conditions text *or* coded · tool calls 100% deterministic · **all channels**. V4: plain text with content blocks · the agent *proactively navigates* sections as the conversation evolves · conditions **always coded** · the agent decides when to use tools from context · **chat only**. Authoring shifts from "prompt engineering plus node-specific best practices" to "closer to pure prompt engineering."
- **V4's three stated goals:** make AOPs easier to write (less reliance on logic nodes for non-technical teams) · reduce structure rigidity (a flexible, adaptive agent is *more* reliable at adhering to instructions) · advance core technology (orchestration that exploits improving frontier models).
- **Simulation results are reported as pass rates per sim.** The AA run: 76/80 runs passed (95%) across 15 sims, with the failures concentrated in cancel-API failure, refund-amount guardrail, and out-of-scope rebook-mid-cancel — i.e. error paths and guardrails, not happy paths.
- **An illustrative customer testing plan across the lifecycle** names owners and success criteria per stage: Build (manual, Preview, QA rubric, customer+Decagon) → Pre-launch (automated, golden suite, Decagon, X% assertions met) → Post go-live (human sampling + automated coverage via scheduled runs and [[Watchtowers]]).

## Questions this raises
- **V4 is chat-only as of 2026-07-08.** So the Flight Cancel *voice* AOP is V2-format — which means the declarative-authoring story in [[Declarative vs Imperative AOPs]] does not yet apply to voice builds. When does V4 reach voice, and what do we say meanwhile to a voice-first buyer who has been shown the V4 pitch?
- V4 makes tool calls agent-decided rather than 100% deterministic. How does that land in a [[Model Risk Review]], where "the agent decides when to call the cancellation API" is a harder sentence than "the node calls it"?
- "Conditions: always coded" in V4 sits oddly against treating [[Coded IFs|coded IFs]] as a last resort. Is the guidance now "write fewer conditions" rather than "prefer text conditions"?

## Embedded source
![[260707 AA AOP v1 Workshop.pptx.pdf]]

## 🔗 Related in this vault
**Concepts introduced here:** [[Testing Across the Agent Lifecycle]] · [[Simulation Personas and Checkpoints]] · [[Audit Logs vs Trace View]]
**Concepts this deepens / corrects:** [[Simulations and Evals]] · [[Declarative vs Imperative AOPs]] (V4 is chat-only) · [[Coded IFs]] (V4 conditions are always coded) · [[Omnichannel and User Memory]] · [[Duet]] · [[Glass Box]] · [[Watchtowers]]
**Sibling sources:** [[AA Flight Cancel — Voice Agent Build Guide]] · [[AA Flight Cancel — Tools Enablement Workshop]]
**See also:** [[Home]] · [[Platform MOC]]

## My take
<!-- The readback case study is the best "glass box earns its keep" story you have — symptom, trace, fix,
     re-run at scale. Worth turning into a demo beat? -->
