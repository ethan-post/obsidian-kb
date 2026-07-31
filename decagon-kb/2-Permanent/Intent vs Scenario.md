---
tags:
  - kind/permanent
  - domain/conversation-design
---
# Intent vs Scenario

An **intent** is *what a user wants to do or get done*; a **scenario** is *the set of contributing factors and edge cases* that determine how a particular user gets routed to the right [[AOP]] to solve that intent. They are two different axes — one intent is reached through many scenarios.

**Why it matters:** Getting good at building agents means separating the two. First enumerate the *critical intents* — a bounded, relatively stable list of what customers actually need. Then design for the many *scenarios*: the context, variations, and edge cases that funnel a given user to the correct intent and its AOP. Conflating them yields either brittle over-specified flows or agents that miss real needs.

**See in:** _(none yet — distilled from a raw ramp capture; add a source when one lands)_

**Related:** [[AOP]] · [[Conversation Design Principles]] · [[Conversation Design Doc (CDD)]] · [[AOP Scoping]]

## My take
Intents are the stable backbone you scope first; scenarios are where the long-tail work — and most of the iteration — actually lives. That's also why scenario variation belongs *inside* one AOP rather than behind a switch to another ([[AOP Scoping]]). It mirrors how [[AOP]]s are intent-selected at runtime yet still have to handle whatever scenario the customer arrives with.
