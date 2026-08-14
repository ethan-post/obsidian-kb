---
aliases:
  - Workspaces
  - Push and Pull
tags:
  - kind/permanent
  - domain/platform
---
# Workspaces and Environment Promotion

**Agent changes move through isolated workspaces into shared environments the same way code moves through branches into main.** You work in a personal workspace cloned from Staging; nothing you do is visible to anyone else until you explicitly **Push** it to Staging, and nothing reaches customers until Staging is **Published** to Production. **Pull** brings other people's Staging changes down into your workspace.

```
Your Workspace ──PUSH──▶ Staging ──PUBLISH──▶ Production
               ◀──PULL───
```

**The four rules that come with it:** always Pull before Push (or you overwrite someone's work) · only Push what's tested (Staging should hold shippable changes only) · use descriptive push messages · **never edit Staging directly** — all edits happen in a workspace. Merge conflicts are resolved by pulling, choosing a version per conflict, then pushing cleanly.

**Why it matters:** This is what makes the rest of Decagon's story safe to say out loud. "Business users can change agent logic themselves" is only reassuring if a business user *cannot* break production by trying — and workspace isolation is the mechanism ("Google Docs drafts for your AI agent… zero risk, maximum experimentation"). It's also the precondition for [[Hands-On Product Access]] and for the [[Workshop Menu|Agent Build workshop]]: you can put a room of the customer's own employees in their real instance because each one is sandboxed. And it turns "version your agent like software — track every change, run controlled rollouts, compare performance across versions, roll back without risk" from a claim into a described mechanism, which is what a [[Model Risk Review]] actually wants (note that *time to rollback* is one of the risk metrics in the [[Decagon Value Framework]]).

**Where the gate goes:** promotion is the natural place to hang a quality bar — the golden set in [[Simulations and Evals]] is what *should* have to pass before Staging → Production, and [[Testing Across the Agent Lifecycle]] is the fuller picture of which tests belong at which boundary.

**A caveat worth carrying:** the environment names are not universal. American Airlines runs an extra **QA** environment between Staging and Dev; the deck's line is that "the core principles still hold true." Expect to map Decagon's three-stage model onto whatever change-control gates an enterprise already has, rather than expecting them to adopt ours.

**See in:** [[AA Flight Cancel — Voice Agent Build Guide]] (Parts 1 and 4 — create a workspace, push/pull) · [[AA Flight Cancel — AOP v1 Workshop]] (cloning a workspace from a colleague's) · [[Decagon Value Framework]] (isolated dev staging, controlled rollouts, roll back without risk)

**Related:** [[Simulations and Evals]] · [[Testing Across the Agent Lifecycle]] · [[Chunked AOP Building]] · [[Duet]] · [[Enterprise Readiness]] · [[Model Risk Review]] · [[Hands-On Product Access]] · [[Glass Box]]

## My take
<!-- Does the Git analogy help or hurt with a non-technical CX buyer? It lands instantly with engineering,
     but "branch" and "merge conflict" may be exactly the vocabulary the AOP pitch is trying to avoid. -->
