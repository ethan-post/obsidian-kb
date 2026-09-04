---
tags:
  - kind/moc
---
# Platform MOC

Map of content for **`domain/platform`** — Decagon platform mechanics. Spun up 2026-07-31 because the domain passed ~15 permanent notes and the flat list in [[Home]] stopped being navigable. Home still links every note; this map gives them a *shape*: what the agent runs on, what constrains it, how you build it, and how you see inside it.

## 1. What the agent runs on
- [[AOP]] — the core primitive: a plain-language procedure the agent reasons through (the AI equivalent of a human SOP).
- [[Knowledge Base]] — the reference library that grounds the *facts* while the AOP drives the *flow*.
- [[Tools and Integrations]] — how the agent acts on the world (Python tools, conversation variables, automations).
- [[Agent-to-Agent Delegation]] — handing a decision or action to *another company's* agent, implemented as an ordinary tool.
- [[Decagon Integration Mechanisms]] — the broader how-we-connect + credential/auth picture (OAuth connectors, MCP, frontend proxying, webhooks, Secrets).
- [[Omnichannel and User Memory]] — one engine and one memory across voice/chat/SMS/email.

## 2. How an AOP is built (the craft inside the primitive)
- [[Declarative vs Imperative AOPs]] — the V2 → V4 shift: state *what*, not *how*. Start here; it governs everything below.
- [[AOP Scoping]] — where to draw the boundary *between* AOPs: one intent cluster, one AOP.
- [[AOP Section Design]] — how to lay sections out *inside* an AOP; section loading makes this a context-budget decision.
- [[Coded IFs]] — the deterministic last resort: hide a section or node outright.
- [[Conversation Design Doc (CDD)]] — the blueprint written *before* the AOP exists.
- [[PRD as AOP Input]] — the upstream spec Duet compiles; its quality sets the ceiling on the build.
- [[Duet]] — the in-platform copilot that analyzes, builds, and investigates in plain English.
- [[Chunked AOP Building]] — build with Duet a few sections at a time; the limit is human review, not the model.
- [[Workspaces and Environment Promotion]] — workspace → Staging → Production, the way code moves through branches.

## 3. What keeps it safe
- [[Guardrails and Guidelines]] — always-on safety rules (guardrails) + brand voice (guidelines).
- [[Supervisor Models]] — the real-time enforcement layer, gating every turn before it reaches the user.
- [[Enterprise Readiness]] — RBAC, PII redaction, certifications, VPC/multi-geo deployment: whether a regulated buyer is *allowed* to buy (`domain/platform` + `domain/strategy`).

## 4. How it's tested and watched
- [[Testing Across the Agent Lifecycle]] — the frame for this whole section: which instrument belongs at which stage, with an owner and a success criterion each.
- [[Simulations and Evals]] — **before** live traffic: bot-to-bot sims, golden set, versioning + traffic split.
- [[Simulation Personas and Checkpoints]] — the craft *inside* a simulation: specific personas, explicit checkpoints.
- [[Watchtowers]] — **during**: LLM-as-judge rubrics across 100% of conversations.
- [[Glass Box]] — **after / always**: message-level forensic trace of what the agent did *and why*.
- [[Audit Logs vs Trace View]] — two debugging instruments, two questions: *what* happened vs *why*.

## 5. What it runs on underneath
- [[Multi-Model Cascade]] — fast SLMs for intent, larger models for generation, supervisors gating each turn.
- [[Open vs Closed Models]] — why that cascade is ~90% open weights, and why the rest of the enterprise isn't there yet.
- [[Voice-to-Voice Latency]] · [[Cascaded vs Speech-to-Speech]] — the voice constraints the cascade exists to satisfy (`domain/voice`, listed here because they're inseparable from the architecture).
- [[Closed-Loop Data as Moat]] — what the observability layer is *for*, strategically: the outcome signal that makes fine-tuning compound (`domain/platform` + `domain/strategy`).

## Open work
- [[IVR Integration Patterns]] — how Decagon deploys on top of an existing IVR/CCaaS stack. Still a `3-Working/` stub with no POV attached.

**See also:** [[Home]] · [[Strategy MOC]] (the sibling map — positioning and field motion) · [[Vault Conventions]]
