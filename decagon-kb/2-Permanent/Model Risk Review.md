---
tags:
  - kind/permanent
  - domain/strategy
---
# Model Risk Review

**In highly regulated industries — finserv above all — a model risk review is not a maybe. It will happen, and it can kill or delay a deal.** It is a procurement gate with its own reviewers, its own artifacts, and its own timeline, running in parallel to the technical evaluation.

**The resourcing problem:** Decagon *has* the internal specialization to answer model risk (the expertise sits with Research — Max Lu), but those people are few and heavily loaded. If model risk only gets addressed when a customer surfaces it, the response is gated on the scarcest resource in the company at the worst possible moment in the deal.

**The move:** frame model risk **proactively** — raise it before the customer does, and position it as something we have expertise getting teams across the hump on rather than a form we fill out. **SEs should inherit ownership of this task** from Research: SEs run the first pass and the framing, and pull specialists in for the genuinely novel questions.

**Why it matters:** This is a deal-stage risk hiding inside a technical topic, and the vault already holds most of the evidence a review asks for — [[Supervisor Models]] (real-time gating of every turn), [[Guardrails and Guidelines]] (explicit, enforced bounds), [[Glass Box]] (message-level auditability of *what and why*), [[Watchtowers]] (100% coverage rather than sampled QA), [[Simulations and Evals]] (pre-production golden set), and [[Open vs Closed Models]] (a defensible account of which models run where and why). Owning the review means assembling that into an answer, not inventing one. It also maps directly onto the **AI leadership** persona in [[Buyer Personas]], whose stated concern is governance.

**See in:** _(none yet — distilled from a raw ramp capture dated 2026-08-05; add a source when one lands)_

**Related:** [[Buyer Personas]] · [[Guardrails and Guidelines]] · [[Supervisor Models]] · [[Glass Box]] · [[Open vs Closed Models]] · [[Customer Readiness as Rate Limiter]] · [[Field Enablement Asks]]

## My take
<!-- What does the reusable artifact look like — a standing model risk pack an SE can send on day one? -->
