---
tags:
  - kind/permanent
  - domain/platform
---
# Tools and Integrations

How the agent *acts on the world*: looking up a transaction, issuing a refund, flagging a dispute for risk review, writing a record back to Epic. Tools connect the [[AOP]] to enterprise systems and do the actual work.

**Why it matters:** Tools are where the classic engineering objection lives — *"what will it take to build all the integrations?"* Decagon's answer: tools are Python that runs in the Decagon environment, can be managed in the customer's own GitHub and pushed in, and are invoked from inside an AOP at runtime.

**Notable mechanics:**
- **Conversation variables** extract information the user said (a phone number, a URL) regardless of how it was transcribed, and reformat it before passing to a tool — directly addressing the STT-garbling problem raised in [[Voice-to-Voice Latency]] / [[Cascaded vs Speech-to-Speech]].
- **Automations** run Python before/after a conversation or in batch (e.g., pull latest Epic data → filter a call list). This is Decagon's answer to "how much of a workflow engine are you?"
- Source-of-truth stays in the customer's systems; Decagon holds the conversation state.

**See in:** [[SimplePay Demo Script]] (Tools building block, flag-for-risk-review) · [[Sutter Health - Decagon Presentation and Demo for Jerry]] (tools, automations, conversation variables)

**Related:** [[Decagon Integration Mechanisms]] (the broader how-we-connect + auth picture) · [[AI Layer vs Rip-and-Replace]] · [[Glass Box]] · [[Knowledge Base]]
