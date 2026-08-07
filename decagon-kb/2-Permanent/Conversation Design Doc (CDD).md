---
aliases:
  - CDD
tags:
  - kind/permanent
  - domain/conversation-design
  - domain/platform
---
# Conversation Design Doc (CDD)

The **blueprint for an [[AOP]]** — the artifact produced *before* building an agent. Introduced in [[Conversational Design Training Session]] as the cornerstone of Decagon's agent-build process. Required for competitive deals and complex AOPs on $1M+ accounts.

**What a CDD contains:** business context & success metrics · customer reference materials · [[AOP Scoping|scope]] / [[Intent vs Scenario|intents]] / resolution paths · a happy-path transcript · business logic (pseudo-AOP).

**What to collect from the customer (6 inputs):** problem statement · SOPs & business logic · customer API docs · historical transcripts · success metrics ([[Deflection]], [[CX Metrics|CSAT]], resolution targets) · intent-volume data (high-frequency vs edge cases).

**The build lifecycle:** Gather info → **CDD** → CDD Review (scored) → AOP Writing → AOP Review (scored). You can feed the source docs to **Claude** to draft the CDD, then draft the AOP from it with [[Duet]] ("paste the conversation-design section into Duet → transform to AOP → test → submit for review").

**Why it matters:** the CDD is where *"simple flows win deals"* is enforced — "an AOP is only as hard to implement as the flow it's built on." It's the discipline behind [[Natural Language vs Black-Box Building]]: don't just execute a customer's SOP, redesign it optimally first (see [[Conversation Design Principles]]).

**See in:** [[Conversational Design Training Session]] (source deck) · applied downstream in [[AOP]] · [[Demo Prep Skeleton]] (POV/scoping)

**Where the inputs come from:** the six inputs above are exactly what a structured discovery/solutioning session is for — see [[Workshop Menu]]. A CDD written without them is [[Customer Readiness as Rate Limiter|the "build proceeds on bad assumptions"]] failure waiting to happen.

**Related:** [[Conversation Design Principles]] · [[Duet]] · [[Deflection]] · [[Workshop Menu]] · [[Customer Readiness as Rate Limiter]]
