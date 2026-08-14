---
tags:
  - kind/literature
  - domain/platform
  - domain/voice
source: _AA Workshop_ Build a Voice Flight Cancel Agent.pdf
---
# AA Flight Cancel — Voice Agent Build Guide

Companion note for the hands-on participant guide from **Workshop 1** of the American Airlines Flight Cancel sprint (17 pages, self-paced, "LEARN vs DO" format). This is the closest thing in the vault to a *scripted enablement workshop*, so it doubles as a template for the Agent Build session in the [[Workshop Menu]].

## TL;DR
Participants create their own isolated workspace, hand [[Duet]] a PRD plus a flow diagram, let it generate the [[AOP]] skeleton **one chunk at a time**, test the result in Preview against three scripted personas, debug with audit logs and trace view, then walk (but do not press) the push-to-staging path. Four skills, in order: [[Workspaces and Environment Promotion|workspaces]] → [[PRD as AOP Input|build from a PRD]] → Preview testing → push/pull.

## Key takeaways
- **Workspaces are the safety net that makes hands-on enablement possible.** "Google Docs drafts for your AI agent" — every workspace is isolated, cloned from Staging, and nothing merges until you explicitly push. That's what lets a room of customer employees build in a real instance with zero risk. See [[Workspaces and Environment Promotion]].
- **Duet draws on four layers of context**, worth knowing because it explains what to feed it and what not to: (1) Decagon's own proprietary AOPs that encode agent-building best practice, (2) an `AGENTS.md` describing how the customer's business works and what Duet may/may not edit, (3) everything in the instance — AOPs, tools, knowledge, guardrails, transcripts, analytics, (4) whatever new material you attach.
- **Chunk the build.** A complex AOP is too large for Duet to produce in one pass (it times out, and the human can't review it all at once). The guide splits Flight Cancel into six chunks — one per AOP section — building tools as each chunk needs them. "Like assembling IKEA furniture, one bag of parts at a time." See [[Chunked AOP Building]].
- **Duet's clarifying questions are a feature, not friction.** "Pay attention to *what* Duet asks — it'll teach you what details matter when designing voice flows." The workshop pre-answers the six most common ones (confirmation tokens, refund language, auth placeholders, booking channel scope, self-serve wording, CSAT collection).
- **Two debugging instruments, two questions.** Audit logs answer *what happened* (which AOP was selected and why, what metadata was set, which tools fired with what payloads); trace view answers *why* (the AOP tree with green/red/gray nodes showing which conditions passed, failed, or were never reached). See [[Audit Logs vs Trace View]].
- **Test cases mock the metadata a real call would carry.** Preview needs PNR, DOB and so on; the workshop supplies saved persona bundles ("Edmund Hillary — The Direct Executive Traveler") that pre-load mock metadata and simulate an outbound call. The three scripted paths — eligible self-service cancel, ineligible (route to a Travel Professional), eligible-but-online-only — are a neat illustration of [[Intent vs Scenario|one intent, three scenarios]].
- **Promotion discipline, stated as rules:** always Pull before Push · only Push when tested · use descriptive push messages · never edit Staging directly.
- **Irreversible actions get a read-back.** The agent states the cancellation cannot be undone and confirms before executing — a concrete instance of a [[Conversation Design Principles|confirm-only-when-required]] design choice, and the pattern behind the "Confirm Cancellation" section existing separately from "Execute Cancellation".

## Questions this raises
- The guide notes AA has **an extra "QA" environment between Staging and Dev**. How much does the promotion story bend per customer, and does that break the "version your agent like software" pitch in enterprise environments with existing change-control gates?
- Duet is told to "be sure to make the AOP / tool change in X workspace" as a defensive habit — is workspace targeting genuinely unreliable, and does that matter when a customer is driving?
- The workshop deliberately stops short of pushing to Staging. What's the equivalent stopping point when the *customer* runs this unsupervised after enablement?

## Embedded source
![[_AA Workshop_ Build a Voice Flight Cancel Agent.pdf]]

## 🔗 Related in this vault
**Concepts introduced here:** [[Workspaces and Environment Promotion]] · [[Chunked AOP Building]] · [[PRD as AOP Input]] · [[Audit Logs vs Trace View]]
**Applies to:** [[AOP]] · [[Duet]] · [[Tools and Integrations]] · [[AOP Section Design]] · [[Simulations and Evals]] · [[Glass Box]]
**Sibling sources:** [[AA Flight Cancel — Tools Enablement Workshop]] · [[AA Flight Cancel — AOP v1 Workshop]]
**Field use:** [[Workshop Menu]] (this *is* an Agent Build session, scripted) · [[Hands-On Product Access]]
**See also:** [[Home]] · [[Platform MOC]]

## My take
<!-- This is the most concrete artifact you have for what "hands-on enablement" actually looks like end to end.
     Worth deciding: is the scripted-guide format the template you want for every Agent Build workshop? -->
