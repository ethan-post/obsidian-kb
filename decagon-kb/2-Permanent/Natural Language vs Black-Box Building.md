---
tags:
  - kind/permanent
  - domain/strategy
---
# Natural Language vs Black-Box Building

Decagon's stated day-one differentiator: agents are built in **plain natural language** ([[AOP]]s) by business/CX owners — *not* coded through an SDK in a black box.

**The TCO argument ([[Sutter Health - Decagon Presentation and Demo for Jerry]]):** the black-box/SDK path makes cost scale faster — you depend on your own engineers, the vendor's engineers, or an SI; you queue behind SOWs. The moment you ask for a *complex* use case, black-box tools force you back into code. Decagon claims the difference shows up not in the end demo but in **build speed and iteration speed** — a claim that's unfalsifiable on a slide, which is why the demo motion has to make it visible ([[Iterate-Live Demo]] · [[Hands-On Product Access]]).

**Corroboration from competitive intel ([[Fortune 500 Sierra Implementation Observations]]):** Sierra took 18 months of "complex prompt tuning and system plumbing," an "army of AI PMs / FDEs / engineers" — "Accenture + product team in a box." That's the people-heavy, low-gross-margin shape of black-box building.

**And the failure mode ([[cx-infrastructure-guide]]):** SDK-based automation shows promise for 3–6 months, then velocity drops and maintenance burden grows; "when the engineer leaves, no one can maintain it."

**The accelerant:** [[Duet]] pushes this further — business teams become orchestrators/spot-checkers.

**What makes it real in the authoring model:** V4 AOPs are written declaratively ([[Declarative vs Imperative AOPs]]). If a business owner had to specify every branch imperatively, "built by CX, not engineering" would collapse back into programming with extra steps.

**See in:** [[Sutter Health - Decagon Presentation and Demo for Jerry]] · [[SimplePay Demo Script]] · [[cx-infrastructure-guide]] · [[Fortune 500 Sierra Implementation Observations]]

**Related:** [[Point Solution vs Platform]] · [[AOP]] · [[Duet]] · [[Declarative vs Imperative AOPs]] · [[Iterate-Live Demo]] · [[Hands-On Product Access]]
