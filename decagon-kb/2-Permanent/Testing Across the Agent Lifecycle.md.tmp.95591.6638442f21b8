---
tags:
  - kind/permanent
  - domain/platform
---
# Testing Across the Agent Lifecycle

**Which test you run is a function of *where in the agent's life* you are, and the instruments are not interchangeable.** Manual Preview, generated simulations, human sampling, and scheduled automated coverage each answer a question the others can't, and a customer's testing plan should name an owner and a success criterion per stage.

| Stage | Approach | Owner | Success criterion |
|---|---|---|---|
| **Build** — AOP development | Manual testing in the Preview widget: real-time interaction, mock metadata | Customer & Decagon | QA rubric |
| **Pre-launch** — "Evaluate" | Automated: static & dynamic tests over a **golden suite** of personas, intents and assertions | Decagon | X% assertions met |
| **Post go-live** — "Monitor" | **Human sampling** of real conversations for thematic issues (batch sampling, QA fields, assignees) | Customer & Decagon | QA rubric |
| **Post go-live** — "Monitor" | **Automated coverage**: scheduled runs and [[Watchtowers]] against specific fixes and critical behaviours (e.g. legal requirements) | Decagon | X% assertions met, daily or weekly |

The last two run as a loop, not a sequence: sampling finds the theme, automated coverage locks the fix in.

**The situational rule, which is the useful compression:**
- **While updating the agent** (AOPs, tools, guidelines, knowledge) → test in Preview or spin up a simulation for instant feedback on *that change*.
- **After completing an AOP** → use simulations to validate branching logic, pressure-test entry conditions, and check edge cases *before* live traffic.
- **Verifying a fix** → create a simulation **from the problematic conversation**, then run it **5–10×**. Once is not evidence: these are non-deterministic systems and a fix that holds one time in five is not a fix.
- **Guarding against regressions** → build a **golden test set** and schedule it.

**Why it matters:** Testing and Analytics is one of the seven named differentiators in the [[Decagon Value Framework]], and this is the substance behind it. The point isn't that Decagon has a test runner — it's that *the customer can own the loop*, which is the same claim as [[Natural Language vs Black-Box Building]] applied to quality rather than build. It also gives the "before / during / after" line in [[Watchtowers]] a concrete owner column, and it's the answer to a [[Model Risk Review]] question that otherwise gets hand-waved: *how do you know a change didn't break something?*

**Two things this frame makes visible:**
- **Testing and debugging are different activities.** Testing identifies *thematic areas* of improvement; debugging identifies *what's wrong* in one conversation ([[Audit Logs vs Trace View]]). Running more sims does not substitute for reading a trace.
- **Where the failures actually land.** In the AA v1 run, 76/80 runs passed (95%) across 15 sims, and every failure sat in an error path or a guardrail — cancel-API failure, refund-amount guardrail, out-of-scope rebook mid-cancel. Happy paths pass early; the coverage that earns its keep is the unhappy kind.

**See in:** [[AA Flight Cancel — AOP v1 Workshop]] ("Your testing toolkit" · "Which situations warrant testing?" · the illustrative customer testing plan · the simulations exercise results) · [[Decagon Value Framework]] (Testing and Analytics differentiator; scheduled regression tests)

**Related:** [[Simulations and Evals]] · [[Simulation Personas and Checkpoints]] · [[Watchtowers]] · [[Audit Logs vs Trace View]] · [[Workspaces and Environment Promotion]] (the golden set is what should gate a promotion) · [[Duet]] · [[Model Risk Review]] · [[Head-to-Head Bakeoffs]]

## My take
<!-- The owner column is the interesting part: pre-launch automated testing is owned by *Decagon*, not the
     customer. Does that contradict the "you fully own your AI" pitch, or is it the on-ramp to it? -->
