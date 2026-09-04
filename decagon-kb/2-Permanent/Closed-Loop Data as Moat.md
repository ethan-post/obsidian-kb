---
tags:
  - kind/permanent
  - domain/strategy
  - domain/platform
---
# Closed-Loop Data as Moat

**If the models are commoditised, the durable asset is the loop: proprietary interactions plus the outcome signal attached to them, fed back into a system that gets measurably better.** Stated as a claim by Hims' CEO — *"the core foundational models, independent of a closed-loop dataset, are not that valuable"* ([[Hims CEO on Building Clinical AI In-House]]).

**What makes a loop *closed*** — all four parts, or it isn't one:
1. **Volume** of real interactions in the domain.
2. **An outcome label** — did the task actually complete, did the patient get the right medication, did the customer come back. Transcripts alone are a corpus, not a loop.
3. **A feedback path** back into the system: fine-tuning, retrieval, rubrics, procedure edits.
4. **A measurable delta** you can point at afterwards.

Most claimed moats fail on (2) and (4).

**Why it matters:** This is the strongest available argument for building rather than buying ([[In-House Build as Competitor]]), so it's the argument to have an answer to. It's also the argument *for* Decagon if you take it seriously rather than deflecting it — Decagon runs a loop too, and it's a different shape:

| | The customer's loop | Decagon's loop |
|---|---|---|
| **Depth** | One domain, very deep — clinical outcomes, their own policies | One layer (the conversation), across every customer in a segment |
| **Breadth** | One company's volume | Many companies' volume; failure modes seen once are fixed for everyone |
| **Feeds** | Their models, their workflows | Decagon Labs fine-tunes ([[Open vs Closed Models]] · [[Multi-Model Cascade]]) |
| **Outcome signal** | Business outcome — did the care task complete | Conversation outcome — [[Deflection|resolution]], [[Escalation]], [[CSAT as Leading and Lagging Indicator|CSAT]], [[Watchtowers|rubric scores]] |

Neither loop is strictly better; they close around different things. The synthesis worth saying out loud is that **they compose** — the customer's domain loop stays theirs (and [[Agent-to-Agent Delegation]] is literally the architecture for that), while the conversation loop is one nobody wants to run themselves at that scale.

**The instrumentation is the moat, not the data.** A buyer with a warehouse full of transcripts and no outcome labels does not have a closed loop; they have storage. The parts of the platform that produce the *signal* — [[Watchtowers]] scoring 100% of conversations, [[Glass Box]] explaining why a turn happened, [[Simulations and Evals]] turning a fixed failure into a regression test — are what closes it. That reframes them from "features" into the mechanism of the moat, which is a better story than listing them as tooling.

**The honest caveat:** "data moat" is the most over-claimed phrase in enterprise AI, and this note should not become a way to smuggle it in. Apply the four-part test to Decagon before applying it to anyone else. Where the cross-customer loop actually shows up in evidence — measured lift, not narrative — is [[Reference Proof Points]].

**See in:** [[Hims CEO on Building Clinical AI In-House]] (the claim) · [[Everyone is wrong about open source AI in the enterprise]] (why fine-tuning on your own distribution is what makes a small model competitive)

**Related:** [[In-House Build as Competitor]] · [[Open vs Closed Models]] · [[Multi-Model Cascade]] · [[Watchtowers]] · [[Glass Box]] · [[Simulations and Evals]] · [[Differentiator Types]] · [[Competitive Landscape]]

## My take
<!-- Does Decagon actually claim a cross-customer data moat, or is that an inference of yours? Worth checking internally
     before using it in a deal — if it's real there should be a number attached to it. -->
