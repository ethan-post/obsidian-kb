---
tags:
  - kind/literature
  - domain/strategy
  - domain/cx
source: 
---
# Hims CEO on Building Clinical AI In-House

**Source / link:** https://x.com/firesidealpha/status/2090779198411685990 (Fireside Alpha, quoting an Andrew Sorkin interview with Hims & Hers CEO Andrew Dudum)
**Author · date:** Andrew Dudum (Hims & Hers) interviewed by Andrew Ross Sorkin · posted 2026-08-21
**Captured:** 2026-08-24

A public, named enterprise buyer saying on camera that it built its own vertical AI agent and that the in-house system now outperforms the vendor it had been building on top of. The vendor named is **Sierra**.

## The exchange (verbatim from the capture)

> **DUDUM:** "You know, the team has been building around platforms like Sierra for the last year, right? … Incredible leading technologies that help customer care coaches and support interact with consumers. We hired Mo Elshenawy, who ran AI Autonomous at Cruise for many years. We think when you're building an ecosystem that's specific to clinical care — when you're actually interacting with doctors, prescribing, and nurses, and pharmacists — building it in-house is critical, and we've seen that. We've launched our first version of this in the last couple of months, and overnight, the amount of care tasks it's handling, the amount of operational tasks it's handling, far surpasses players like Sierra and others."
>
> **SORKIN:** "Okay, so what does that say about Sierra? Is it that these agentic systems are too expensive? They don't work as well? The cost of creating your own is coming down to a point where now it makes sense?"
>
> **DUDUM:** "I think what it says is that the core foundational models, independent of a closed-loop dataset, are not that valuable. That's my honest opinion."

A reply in the thread (@PhysicianLogic2) sharpens the same point: *"Healthcare context is the differentiator. A generic model can sound polished, but clinical usefulness depends on understanding the patient, the workflow and the consequences of being wrong."*

The thread also notes, separately, that Bret Taylor (Sierra) had recently argued on Acquired that "moats now decay from the top" and that **pace** is the only durable edge — which is the counter-argument sitting right next to the criticism.

## Takeaways (in my own words)
- **The in-house build is a competitor, and it's one that doesn't show up on a competitive slide.** Hims spent a year building *on* a vendor platform, learned the domain, then replaced it. That's a loss pattern no [[Competitive Landscape]] entry currently describes: the customer becomes the competitor.
- **The stated reason isn't cost or capability — it's data.** Dudum's claim is that foundation models without a **closed-loop dataset** aren't worth much. The asset he thinks matters is proprietary production data plus the outcome signal attached to it, not the model.
- **It's a vertical-depth argument, not a general one.** He scopes it to clinical care specifically: doctors, prescribing, nurses, pharmacists. The higher the consequence of being wrong and the deeper the domain workflow, the stronger the pull to build.
- **He needed a senior AI hire to do it** (Mo Elshenawy, ex-Cruise). That's the cost of entry, and it's the honest counter: this path is available to companies that can recruit an autonomous-vehicles AI leader, which is not most buyers.
- **"Overnight" and "first version" are doing a lot of work.** A two-month-old first version outperforming a year-old integration is a claim about *scope and iteration speed*, not about a mature production system carrying regulated volume. It's the same measurement problem as a [[Head-to-Head Bakeoffs|bakeoff]] — the comparison is between two things in very different states.

## Questions this raises
- What is Decagon's answer when a buyer says "we'll build it"? Is it [[Agent-to-Agent Delegation]] (be additive to their build), the [[AI Delivery Model]] (time to value they can't match), or [[Enterprise Readiness]] (the controls they'd have to build themselves)?
- Does the closed-loop-data argument actually cut *against* Decagon, or for it? Decagon's loop spans many customers in a segment and feeds [[Open vs Closed Models|fine-tuned CX models]]; the customer's loop is deeper but narrower. Which loop wins is an empirical question worth a stance.
- Is Hims' data actually closed-loop for *support*, or for *clinical outcomes*? Those are different datasets, and the argument is much stronger for the second.

## 🔗 Related in this vault
**Concepts:** [[In-House Build as Competitor]] · [[Closed-Loop Data as Moat]] · [[Competitive Landscape]] · [[Open vs Closed Models]] · [[Point Solution vs Platform]] · [[Agent-to-Agent Delegation]] · [[Differentiator Types]]
**See also:** [[Home]] · [[Fortune 500 Sierra Implementation Observations]] (the other public Sierra critique) · [[Strategy MOC]]

## My take
<!-- Dudum is a customer publicly explaining why he left a vendor. That's worth more than any analyst note.
     Does the "closed-loop dataset" line change how you answer "why not build it ourselves?" -->
