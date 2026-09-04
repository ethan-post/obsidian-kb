---
tags:
  - kind/permanent
  - domain/platform
  - domain/strategy
---
# Enterprise Readiness

**The security, compliance and deployment posture that decides whether a regulated enterprise is *allowed* to buy — separate from whether it wants to.** This is the checklist a procurement, security or compliance reviewer works through, and it is one of the seven named differentiators in the [[Decagon Value Framework]].

**What the posture consists of:**
- **Access and data controls** — custom **RBAC** · **custom PII redaction rules** so sensitive data never reaches the model · audit logs on every tool call and data lookup · custom retention policies.
- **Certifications** — SOC II, GDPR, HIPAA, CCPA, PCI.
- **Deployment flexibility** — cloud choice (GCP or AWS) · tenancy (SaaS **or customer VPC**, for strict data-residency requirements) · networking (e.g. PrivateLink) · multi-geo hosting.
- **Layered guardrails** — configurable **input filters** catching adversarial/jailbreak attempts in real time, and **output filters** fact-checking every response before it's sent. Bad-actor and hallucination detection, plus anomaly and programmatic-traffic protection out of the box. Enforced by [[Supervisor Models]]; authored as [[Guardrails and Guidelines]].
- **Change control** — versioning to govern rollouts, isolated workspaces, production approvals ([[Workspaces and Environment Promotion]]).
- **Scale and continuity** — 100M+ conversations served, 99.9% uptime SLA, multilingual support.

**Why it matters:** These are the *required capabilities* a risk-driven buyer names, which is what makes them the lever rather than the footnote — a capability only counts if it lands on something the buyer already tracks ([[Value Drivers]]). The risk driver's metrics are hallucination rate/groundedness, uptime, security incidents, **time to rollback**, and MTTR, and every item above maps to one of them. This is also the evidence file a [[Model Risk Review]] consumes: that note is about *owning the process*; this one is the *inventory* the process asks for.

**The messaging trap, flagged in the source:** the framework marks "minimise engineering lift to build enterprise-grade controls in-house" and "reduce cost of ownership" as resonating with **business** personas rather than engineering ones. Telling a platform team that Decagon spares them from building controls can read as telling them their work was unnecessary. Same caveat as the AOP "less reliance on engineering" line — see [[Buyer Personas]].

**Where it's been proven:** Affirm (3M+ conversations in 3 months, 78% deflection under FinServ compliance) · Chime (unified chat + voice with enterprise governance) · Rippling (HR/payroll/IT, sensitive workflows) · partnerships named with AMEX, JPMC, Delta. Fuller roster at [[Reference Proof Points]].

**See in:** [[Decagon Value Framework]] (Enterprise Readiness differentiator; Mitigate Risks value driver; "Guardrails and Enterprise Readiness" under How We Do It / Better)

**Related:** [[Model Risk Review]] · [[Guardrails and Guidelines]] · [[Supervisor Models]] · [[Glass Box]] · [[Workspaces and Environment Promotion]] · [[Decagon Integration Mechanisms]] · [[Value Drivers]] · [[Buyer Personas]] · [[Open vs Closed Models]] · [[In-House Build as Competitor]] (this is the part of the build a team never prices)

## My take
<!-- VPC deployment is the biggest one here and it barely gets mentioned in the demo motion. Worth leading with
     it in healthcare/finserv discovery rather than waiting for security review to ask? -->
