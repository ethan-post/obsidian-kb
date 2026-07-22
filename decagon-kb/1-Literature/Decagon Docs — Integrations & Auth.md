---
tags:
  - kind/literature
  - domain/platform
source: docs.decagon.ai
---
# Decagon Docs — Integrations & Auth

Notes from the Decagon **product + internal docs**, pulled 2026-07-22 to answer an integration/credential question → distilled into [[Decagon Integration Mechanisms]].

## Source pages
**Product** (https://docs.decagon.ai):
- `integrations/custom-integrations/overview` — Variables: **Secret** vs **Integration token**
- `api/auth-overview` — layered auth (widget / API / SSO)
- `api/connecting-your-api` — **frontend requests** (no creds to Decagon)
- `build/tools/tools` — integration tokens for tools
- `build/tools/mcp` — connect an **MCP server**
- `integrations/custom-integrations/integration-guides` — **shared secret** for inbound webhooks
- `integrations/genesys-purecloud` — OAuth connector example (CCaaS handoff)

**Internal** (https://docs-internal.decagon.ai):
- `implementations/technical/integrations-101` — secrets + glossary (CCaaS, authN vs authZ)
- `implementations/technical/foundations-101#2-auth-method` — auth-method testing checklist for ADMs
- `customer-team/ai-tooling` — working in a customer's external GitHub repo (via a Decagon-specific GitHub account)

## Takeaways (in my words)
- **Credentials** live in an encrypted **Secrets** store (*Settings › Security › Secrets*; "team secrets"). Reference via `ctx.get_variable()`; never hardcode.
- **Integration tokens** from connected apps (Salesforce/Zendesk/…) are injected at runtime and **auto-refreshed** on expiry.
- Integration is **multi-path**: prebuilt OAuth connectors · MCP servers · custom Python tools (GitHub-managed) · automations · frontend-request proxying · inbound webhooks (shared-secret).
- Auth is **layered** (widget → Decagon, Decagon → your API, SAML SSO via Okta/Azure) and built so raw credentials aren't shared directly.
- To test an integration, confirm **base URL/environments + auth method** with the customer (foundations-101 checklist).

## Questions this raises
- For a given enterprise stack, which path is *preferred* (native connector vs MCP vs frontend proxy) and what are the latency/security tradeoffs?
- SOC 2 / data-residency specifics (not captured on these pages).

## 🔗 Related in this vault
**Concepts:** [[Decagon Integration Mechanisms]] · [[Tools and Integrations]] · [[Integration Debt]]
**See also:** [[Home]]
