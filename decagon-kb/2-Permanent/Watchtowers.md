---
tags:
  - kind/permanent
  - domain/platform
---
# Watchtowers

**LLM-as-a-judge quality management run against 100% of conversations** (not a random QA sample). You define a rubric describing scenarios to detect, and Decagon classifies every conversation into those buckets.

**Example ([[SimplePay Demo Script]]):** an "account lifecycle signals" watchtower flags conversations where a customer signals cancellation intent or switching to a competitor — surfacing that "network-effect pressure / product-fit concerns" drive churn intent. A *proactive* insight from real conversations.

**Why it matters:** This is the fix for the [[cx-infrastructure-guide|QA failure mode]] — "QA is reactive, random sampling, trends emerge too late." Watchtowers are the runtime/continuous complement to pre-launch [[Simulations and Evals]] and per-turn [[Supervisor Models]]. When [[Escalation]] spikes, watchtowers are the first place to look for root cause.

**Testing, three timeframes:** before ([[Simulations and Evals|simulations]]) · during (watchtowers) · after (Insights + [[Duet]]).

**See in:** [[SimplePay Demo Script]] (Watchtowers section)

**Related:** [[Glass Box]] · [[Deflection]] · [[CSAT as Leading and Lagging Indicator]] (getting from a headline metric down to its drivers) · [[Model Risk Review]] (100% coverage, not sampling, is the answer to "how do you know?") · [[Closed-Loop Data as Moat]] (rubric scores across every conversation are the outcome signal that closes the loop)
