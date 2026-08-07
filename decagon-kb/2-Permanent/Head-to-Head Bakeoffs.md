---
tags:
  - kind/permanent
  - domain/strategy
---
# Head-to-Head Bakeoffs

**Avoid running a live, parallel, head-to-head bakeoff in production.** The preferred alternatives, in order: run the bakeoff **non-production**, or push the customer to **downselect to a single vendor** and run the production pilot with that vendor alone.

**Why it matters:** A parallel production bakeoff splits everything that makes a pilot succeed. The customer's dedicated program lead, their subject-matter experts, and their integration work all get halved — which is precisely the [[Customer Readiness as Rate Limiter|readiness]] resource that was already the binding constraint. Worse, it measures the wrong thing: both agents get evaluated at whatever state they reach under a fraction of the customer's attention, so the comparison rewards whoever demos best out of the box rather than whoever iterates fastest, which is Decagon's actual edge ([[Natural Language vs Black-Box Building]] · [[Iterate-Live Demo]]).

**Where a bakeoff *is* fine:** non-production. [[Simulations and Evals]] is the honest venue for a comparison — a defined golden set, scripted probes, pass/fail assertions — and it costs the customer no live traffic and no integration debt to run.

**See in:** _(none yet — distilled from a raw ramp capture on production pilot guidelines dated 2026-08-04; add a source when one lands)_

**Related:** [[Customer Readiness as Rate Limiter]] · [[Competitive Landscape]] · [[Simulations and Evals]] · [[Iterate-Live Demo]] · [[Point Solution vs Platform]]

## My take
<!-- When the customer insists on a parallel bakeoff anyway, what are the terms worth negotiating for? -->
