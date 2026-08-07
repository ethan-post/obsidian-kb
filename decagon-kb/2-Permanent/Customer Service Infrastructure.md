---
tags:
  - kind/permanent
  - domain/cx
---
# Customer Service Infrastructure

The **systems, processes, and people** that let a company respond to customer issues. Its job is threefold: resolve issues, do it cost-effectively, and build loyalty rather than frustration ([[cx-infrastructure-guide]]).

**The six systems** most orgs assemble piecemeal:
1. **Contact Routing & Queuing** — Genesys, NICE, Avaya (IVR/chatbot triage → agent queue; how we sit on top of it is open work in [[IVR Integration Patterns]])
2. **Ticketing & Workflow** — Zendesk, Salesforce Service Cloud, Jira SM
3. **Knowledge Management** — Confluence, ServiceNow (→ the [[Knowledge Base]] an AI agent needs)
4. **Workforce Management** — forecast, schedule, adherence
5. **QA & Analytics** — Gong, Calabrio (→ the reactive-sampling problem [[Watchtowers]] fix)
6. **CRM & Customer Data** — Salesforce, HubSpot (agents waste ~30% of time gathering context across silos)

**Why it matters:** This is the terrain Decagon layers *on top of*, not replaces — see [[AI Layer vs Rip-and-Replace]]. Knowing which of the six a prospect has (and where the seams leak) is core discovery, and maps onto the [[CX Maturity Curve]]. Doing that inventory deliberately is the **Technical Systems Exploration** session in the [[Workshop Menu]].

**See in:** [[cx-infrastructure-guide]] (Part 1)

**Related:** [[CX Metrics]] · [[Escalation]] · [[Omnichannel and User Memory]] · [[Workshop Menu]]
