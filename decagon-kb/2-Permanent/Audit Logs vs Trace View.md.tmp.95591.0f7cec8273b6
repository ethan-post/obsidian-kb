---
aliases:
  - Trace View
  - Audit Logs
  - Agent Workbench
tags:
  - kind/permanent
  - domain/platform
---
# Audit Logs vs Trace View

**Decagon's debugging surface is two instruments answering two different questions, and reaching for the wrong one wastes the session.** Audit logs answer ***what* happened**; trace view answers ***why***.

| Instrument | What it shows | Reach for it when |
|---|---|---|
| **Audit logs** | A chronological list of events for a message: which [[AOP]] was selected (with rationale), what metadata was set, which tools fired and their payloads in/out | "Did the right thing run?" — wrong AOP selected, tool didn't fire, tool returned junk |
| **Trace view** | A visual map of the AOP executed node by node — green (ran / condition true), red (condition false), gray (never reached) — with model rationales on hover | "Why did it go there?" — why did this condition evaluate false, why did we block at this Wait Until, why did this node error |
| **Duet / Agent Workbench** | Natural-language interrogation of the conversation. Duet = conversation-level; Workbench (opened from trace view) = message-level | "Explain it and suggest the fix" — you have the trace but not the diagnosis |

**Why it matters:** This is [[Glass Box]] made operational. "Glass box, not black box" is a positioning claim; these three views are the thing that has to exist for the claim to survive a customer actually trying to debug something. The gray nodes are the underrated part — a node that *exists in the AOP but was never reached* is invisible in a transcript and obvious in a trace, and that's the failure mode behind most "the agent ignored my instruction" reports.

**The loop it belongs to** — from the read-back case study, which is worth remembering as a whole:
1. **Symptom** in a transcript: the agent said the literal words "departure city… arrival city… departure date."
2. **Diagnose** in trace view: the text node referenced variable names in a way the model read as literal text — *not* a tool failure. Duet independently confirmed `get_reservation_details` had returned Dallas / New York / 2026-07-15 correctly.
3. **Fix** the smallest thing: rewrite the text node with an explicit instruction to substitute actual values.
4. **Validate at scale:** create a simulation *from that conversation*, add an assertion on the problematic message, re-run → 5/5. See [[Simulation Personas and Checkpoints]] and [[Testing Across the Agent Lifecycle]].

The shape of that loop is the argument: debugging isn't finished when you understand the bug, it's finished when a repeatable test would catch it coming back.

**See in:** [[AA Flight Cancel — AOP v1 Workshop]] (Debugging Overview; the City-and-Date Readback case study) · [[AA Flight Cancel — Voice Agent Build Guide]] ("Inspect with Audit Logs" — the two-ways-to-debug table)

**Related:** [[Glass Box]] · [[Duet]] · [[Testing Across the Agent Lifecycle]] · [[Simulation Personas and Checkpoints]] · [[Simulations and Evals]] · [[AOP Section Design]] · [[Coded IFs]] · [[Model Risk Review]]
