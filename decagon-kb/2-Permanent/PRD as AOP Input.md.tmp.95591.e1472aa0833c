---
tags:
  - kind/permanent
  - domain/platform
  - domain/conversation-design
---
# PRD as AOP Input

**[[Duet]] builds an [[AOP]] by compiling an upstream written spec, so the quality of that document — not the cleverness of the prompt — sets the ceiling on the build.** In the American Airlines sprint the spec was a **PRD**: a policy/workflow document describing the flow, plus a diagram, plus a *Tool / API Requirements* table listing every API, tool name, input and output the flow needs. You attach it to Duet, name the tools and sections that already exist, and Duet returns a build plan and the AOP skeleton.

**What the spec has to carry** to be compilable:
- The **workflow and policy** in prose — what's in scope, what isn't, what the agent must never say.
- The **scope deltas**, explicitly. The AA prompt says the attached image "is slightly out of date on scope — main changes are that awards tickets and chat are not in scope." Duet can reconcile that if you tell it; it cannot guess.
- The **tools and APIs**, named, with inputs and outputs — Duet cross-checks this against the instance and folds it into the plan.
- Pointers to **reusable elements that already exist**: "use the global Authentication section that already exists (reference the 'Rebook or Reaccommodate' AOP)"; "reference the tools that already exist in the `flight_cancel` tool folder."

**Why it matters:** This changes where the effort sits. If the spec is good, generation is cheap and the human's job is review ([[Chunked AOP Building]]); if the spec is vague, Duet's clarifying questions become the design session — held late, in a chat window, with whoever happens to be driving. Duet asks 2–6 questions per build; **which questions it asks is a defect report on the spec**. Anticipating them ("front-load these details before Duet asks") is the whole skill.

**Relationship to the CDD:** the [[Conversation Design Doc (CDD)|CDD]] is Decagon's own version of this artifact and a stronger one — it forces business context, success metrics, scoping, a happy-path transcript, and business logic before anyone opens the builder. A customer PRD is what you get when the customer wrote the spec; a CDD is what you get when conversation design did. Both feed the same compiler, and the CDD workflow already ends in "transform to an AOP with Duet." The lesson from the AA build is that **whichever artifact exists, its gaps show up as AOP defects later** — which is exactly the knowledge gap [[Customer Readiness as Rate Limiter]] warns stalls a design.

**See in:** [[AA Flight Cancel — Voice Agent Build Guide]] (Part 2, Step 1 — the PRD + flow PNG handed to Duet) · [[AA Flight Cancel — Tools Enablement Workshop]] ("tool builds start from your PRD") · [[AA Flight Cancel — AOP v1 Workshop]] (a test-case CSV attached the same way for the v1 build)

**Related:** [[Conversation Design Doc (CDD)]] · [[Duet]] · [[Chunked AOP Building]] · [[AOP]] · [[Tools and Integrations]] · [[Customer Readiness as Rate Limiter]] · [[Conversation Design Principles]]

## My take
<!-- Is the right move to insist on a CDD even when the customer arrives with a PRD they're proud of? -->
