---
tags:
  - kind/literature
  - domain/cx
source: cx-infrastructure-guide_v2.html
---
# CX Reference Architecture

Companion note for **`cx-infrastructure-guide_v2.html`** — the expanded (v2) rendering of the ramp guide. Its unique addition over the markdown [[cx-infrastructure-guide]] is a **Reference Architecture** section: what a real CX stack looks like, enterprise vs mid-market, and how the pieces (fail to) talk.

> 📄 Open the full rendered guide: [[cx-infrastructure-guide_v2.html]]

## The stack, in five layers
1. **Contact management** — CCaaS (Genesys, NICE, Amazon Connect, Five9), omnichannel routing, IVR, chat, email.
2. **Customer data** — CRM (Salesforce, Dynamics), ticketing (Zendesk, ServiceNow), [[Knowledge Base]], data warehouse (Snowflake, BigQuery).
3. **Agent enablement** — unified agent desktop, QA tooling, workforce mgmt, real-time knowledge retrieval.
4. **Automation & intelligence** — RPA, chatbots, analytics.
5. **Integration middleware** — iPaaS (MuleSoft, Boomi), webhooks, ETL.

## Enterprise vs Mid-Market
| Dimension | Enterprise (10k+) | Mid-Market (<10k) |
|---|---|---|
| Omnichannel | Native across channels | Siloed by channel |
| Routing | Skill-based | Round-robin / queue |
| Integration | iPaaS + APIs | Point-to-point, manual |
| Automation | Bots, RPA | Templates, canned responses |
| Data | Unified warehouse | Siloed, manual reporting |
| QA | Continuous scoring | Spot checks |
| Cost/contact | Often lower (scale) | Often higher (manual) |

This maps onto the [[CX Maturity Curve]] — where a prospect sits determines which layers are missing.

## How the pieces talk
Integration is where most orgs struggle — see **[[Integration Debt]]** for the four patterns (fragmented → unidirectional → hub-and-spoke → bidirectional real-time) and why this is Decagon's [[AI Layer vs Rip-and-Replace|layer]] wedge.

## 🔗 Related in this vault
**Base version:** [[cx-infrastructure-guide]] (the markdown guide) · rendered: [[cx-infrastructure-guide_v2.html]]
**Concepts:** [[Customer Service Infrastructure]] · [[Integration Debt]] · [[CX Maturity Curve]] · [[Omnichannel and User Memory]] · [[CX Metrics]]
**Strategy:** [[AI Layer vs Rip-and-Replace]] · [[Point Solution vs Platform]] · map at [[Home]]

## My take
<!-- For a given prospect, which layer is the weakest link — and which Decagon capability attacks it? -->
