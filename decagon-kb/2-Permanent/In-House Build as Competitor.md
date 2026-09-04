---
tags:
  - kind/permanent
  - domain/strategy
---
# In-House Build as Competitor

**The customer's own engineering team is a competitor, and in deep verticals it is often the strongest one — because it is the only "vendor" in the deal that already owns the domain data and the workflow.** It never appears on a competitive slide, it is never disqualified in procurement, and it wins quietly by simply never signing.

**The pattern, as it actually plays out** ([[Hims CEO on Building Clinical AI In-House]]): the buyer adopts a vendor platform, spends a year learning what the problem really looks like *through* that platform, hires a senior AI leader, and then replaces the vendor with an internal system. The vendor funded the buyer's education. Hims' CEO said this publicly about Sierra: building in-house is "critical" when you're "interacting with doctors, prescribing, and nurses, and pharmacists."

**The argument they use is about data, not capability.** The claim isn't "your product is bad" — Dudum called Sierra "incredible leading technologies." It's that foundation models *without a proprietary closed-loop dataset* aren't worth much, so the durable value lives with whoever owns the data and the outcomes. See [[Closed-Loop Data as Moat]] for the claim itself and the counter to it.

**Why it matters:** This is a different objection from every other one in [[Competitive Landscape]], and it fails differently. Against Sierra you argue [[Natural Language vs Black-Box Building|iteration speed]]; against Epic you argue [[AI Layer vs Rip-and-Replace|the layer]]; against an in-house build you're arguing against the buyer's own team, in front of them, which is the one competitive conversation where being right is not enough. It also lands hardest on exactly the accounts worth the most: high-consequence, deep-workflow verticals (clinical care, financial services) — the same accounts where [[Enterprise Readiness]] and [[Model Risk Review]] make the deal long.

**The tells that a build is in play** — worth listening for, in the same way as the vendor tells in [[Vendor Tells in Discovery]]:
- A recent senior AI/ML leadership hire with no obvious product to run.
- "Platform team," "internal agent framework," or an existing orchestrator the customer names with pride (which is also the [[Agent-to-Agent Delegation]] opening).
- Framing the evaluation as *build vs buy* rather than vendor A vs vendor B — [[Reference Proof Points|Notion ran exactly this comparison]] before buying.
- A stated belief that their domain is too specific for any vendor.

**The three honest answers**, roughly in order of strength:
1. **Be additive, not either/or.** If they've built an orchestrator and domain sub-agents, [[Agent-to-Agent Delegation]] means their investment survives the purchase and Decagon owns the conversation layer on top. This turns a displacement fight into an additive one — the single best reframe available.
2. **Time to value and the cost of the parts they haven't priced.** The build estimate is always the happy path. [[Enterprise Readiness]] (RBAC, PII redaction, SOC II/HIPAA, VPC deployment), [[Supervisor Models]], [[Watchtowers]], [[Simulations and Evals]] and [[Glass Box]] are each a program of their own, and none of them are the thing the internal team is excited to build. The [[AI Delivery Model]] is the counter-proposal.
3. **Rate of change.** A build is a snapshot; the question is who is better in eighteen months. That's the same [[Differentiator Types|"Comparative, not Unique"]] logic that makes iteration speed the pitch — but note it cuts both ways here, because an internal team iterating on its own domain is fast too.

**What not to do:** argue that their team can't build it. They can — Hims did in a couple of months. The winnable argument is *what it costs them to keep building it*, and what they'd rather have those engineers doing.

**See in:** [[Hims CEO on Building Clinical AI In-House]] · [[Reference Proof Points]] (Notion weighed build vs buy before running its RFP)

**Related:** [[Closed-Loop Data as Moat]] · [[Competitive Landscape]] · [[Agent-to-Agent Delegation]] · [[AI Layer vs Rip-and-Replace]] · [[Point Solution vs Platform]] · [[AI Delivery Model]] · [[Enterprise Readiness]] · [[Buyer Personas]] · [[Vendor Tells in Discovery]]

## My take
<!-- Which of the three answers do you actually lead with in healthcare? The A2A reframe is the strongest on paper,
     but it concedes the domain logic — and [[Agent-to-Agent Delegation]] already flags that as the uncomfortable read. -->
