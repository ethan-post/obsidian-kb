---
tags:
  - kind/permanent
  - domain/platform
---
# Chunked AOP Building

**Build an [[AOP]] with [[Duet]] one chunk at a time — a few sections per pass, reviewed and applied before requesting the next — rather than asking for the whole thing in one shot.** A chunk is roughly one AOP section plus whatever [[Tools and Integrations|tools]] that section needs; you build the tools before moving on.

**The two reasons, and only one of them is technical:**
1. A complex AOP is more than Duet can reliably produce in a single pass — it may time out mid-generation.
2. **The human can't review it all at once.** A 6-section AOP arriving as one wall of generated text gets skimmed, not read, which defeats the point of having a business owner in the loop.

The second reason is the durable one. "Like assembling IKEA furniture — one bag of parts at a time."

**Why it matters:** This is the practical shape of [[Natural Language vs Black-Box Building]] under load. The pitch is that a business owner *owns* their agent logic; ownership means having actually read it. Chunking is what keeps the generated artifact inside the reviewer's attention span, which is why the instruction to Duet is explicitly *"draft the changes and then I will tell you to apply them once I've reviewed"* and *"do not move onto the next chunk until I tell you to."* It also aligns the build unit with the reasoning unit — chunks map onto sections, so the chunk boundary is a [[AOP Section Design|section-design]] decision you're forced to make deliberately instead of discovering later.

**Practical notes:**
- Duet may take 60+ seconds per chunk. That's normal; don't refresh.
- Duet produces a good *skeleton* and you will refine the details — most of it during test-and-debug. Building AOPs is iterative by design.
- Tell Duet which workspace to write to ("be sure to make the AOP / tool change in X workspace") — see [[Workspaces and Environment Promotion]].
- Duet's clarifying questions between chunks are signal: they mark the places the upstream spec was ambiguous, which is feedback on the [[PRD as AOP Input|PRD]] as much as on the AOP.

**See in:** [[AA Flight Cancel — Voice Agent Build Guide]] (Part 2, Step 3 — the six-chunk build plan for Flight Cancel) · [[AA Flight Cancel — Tools Enablement Workshop]] (tools built per chunk as Duet calls for them)

**Related:** [[AOP]] · [[Duet]] · [[AOP Section Design]] · [[PRD as AOP Input]] · [[Workspaces and Environment Promotion]] · [[Declarative vs Imperative AOPs]] · [[Natural Language vs Black-Box Building]]
