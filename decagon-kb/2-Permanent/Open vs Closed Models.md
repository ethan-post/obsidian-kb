---
tags:
  - kind/permanent
  - domain/strategy
  - domain/platform
---
# Open vs Closed Models

Model choice is a function of **use-case maturity**, not ideology or cost. A new use case wants the smartest general-purpose (closed, frontier) model, because you don't yet know the shape of the problem and intelligence you might not need is worth paying for. Once a use case is fully built out — you know the input distribution, the required behaviors, the failure modes — the trade flips: general intelligence becomes overhead and you want the smallest, fastest model fine-tuned to do your one thing extremely well.

**This resolves the apparent paradox** ([[Everyone is wrong about open source AI in the enterprise]]): open-source share of enterprise LLM spend *fell* to 11% (from 19%) even as open models closed the capability gap. That's a denominator problem, not open source losing — enterprises shifted from building to buying and spun up thousands of brand-new, immature use cases at once, and new use cases run on frontier models.

**Why Decagon is ~90% open source:** it had no other option, not a cost decision. Customer-service agents live or die on [[Voice-to-Voice Latency]] — a conversation with 8-second turns isn't a product — so you need small, fast models. Small models only clear the quality bar through heavy task-specific fine-tuning, and the frontier labs don't sell *small + fine-tunable*. Small + fine-tuned means open weights. This is the economic argument underneath [[Multi-Model Cascade]]; cost savings and enterprise comfort with self-hosting are side effects.

**The counterweight — why it's slow:** fine-tuning takes effort, data volume, and expertise most orgs don't have. It only pays once a use case is high-ROI *and* already deployed at scale with a finalized agent "shape." Until then, plugging in a closed frontier model is simply easier — no infrastructure to own, free rein to iterate. So open-source spend share will inflect up eventually, but on a multi-year horizon.

**Why it matters:** CX is unusually far along this curve (well-understood workflows, enormous volume, tight quality bars), which is why Decagon is optimizing where most enterprises are still exploring. Being able to explain the *trade-off* — rather than evangelize one side — is itself a [[Point Solution vs Platform|platform-maturity]] signal to a technical buyer, and a talking point against vendors whose model story is "we call the best API."

**See in:** [[Everyone is wrong about open source AI in the enterprise]] (Jesse Zhang, 7/6/2026)

**The argument turned against vendors:** if what matters is a model fine-tuned on your own distribution, a buyer with deep proprietary domain data can conclude the logical move is to build rather than buy — that's exactly the Hims argument ([[Closed-Loop Data as Moat]] · [[In-House Build as Competitor]]). This note and that one are the same economics read from opposite sides of the table. *— Added 2026-09-04.*

**Related:** [[Multi-Model Cascade]] · [[Voice-to-Voice Latency]] · [[Point Solution vs Platform]] · [[Competitive Landscape]] · [[Model Risk Review]] (the "which models run where, and why" answer a regulated buyer requires) · [[Closed-Loop Data as Moat]] · [[In-House Build as Competitor]]

## My take
This speaks to the value of open-source models, fine-tuning, and the ability to dramatically configure model behavior around a use case. It also verifies that Decagon as a platform is mature enough to understand the trade-offs between open and closed source. The reality is we use **both** — each purpose-built for the task at hand.

*Open question (from the source note): do other vendors see it this way? Is this a tactical differentiator, or just a thought-leadership one?*
