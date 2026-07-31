---
tags:
  - kind/permanent
  - domain/platform
---
# Decagon Integration Mechanisms

How Decagon connects to and authenticates against a customer's systems. This is the answer to the recurring engineering objection — *"how do you actually integrate, and is it secure?"* — and it corrects the assumption that bespoke in-platform tools are the only path.

**Connection methods (it's more than one):**
- **Prebuilt / connected integrations** — OAuth connections to platforms like Salesforce, Zendesk, Genesys, Intercom, Front; Decagon manages the token.
- **MCP servers** — connect external tools via Model Context Protocol (static token *or* a runtime auth-tool; optional egress proxy for a stable IP).
- **Custom tools** — Python running in Decagon, invoked from an [[AOP]]; editable in the customer's own GitHub repo and pushed in.
- **Automations** — Python run pre/post/batch (e.g. pull + filter records before a campaign).
- **Frontend-request proxying** — Decagon posts to the customer's site; the site calls its own API with its existing auth and returns results, so **no credentials are ever exposed to Decagon**.
- **Inbound webhooks** — validated with a shared secret.

**Credentials & auth — the "credential vault," confirmed:**
- **Secrets** — encrypted values (API keys, bearer/signing secrets) under *Settings › Security › Secrets*. Referenced via `ctx.get_variable()`; never hardcoded.
- **Integration tokens** — access tokens from connected integrations, injected at runtime and **auto-refreshed** on expiry.
- **Layered auth:** widget auth (user → Decagon), API auth (Decagon → your API), SAML SSO for admins (Okta / Azure Entra), end-user login Decagon never stores — designed so sensitive credentials aren't shared directly.

**Resolves the open question (Ethan, 7/22):** the credential vault exists (encrypted Secrets + auto-refreshed integration tokens), and bespoke tools are **not** the only method — prebuilt OAuth connectors, MCP, frontend proxying, and webhooks all exist. Source-of-truth stays in the customer's systems (see [[Tools and Integrations]]), which is what makes the [[AI Layer vs Rip-and-Replace|AI-layer]] pitch credible and dissolves [[Integration Debt]].

**See in:** [[Decagon Docs — Integrations & Auth]] (product + internal docs, 2026-07-22) · [[Sutter Health - Decagon Presentation and Demo for Jerry]] (tools/automations/API Q&A)

**Related:** [[Tools and Integrations]] · [[Integration Debt]] · [[AI Layer vs Rip-and-Replace]] · [[IVR Integration Patterns]] (open work: which *deployment* pattern to pick on top of a legacy telephony stack)

## My take
<!-- Does this "pass the sniff test" for an enterprise platform team? Where's the weakest point (frontend-proxy latency? secret rotation ownership?) — draft your POV here. -->
