---
tags:
  - kind/fleeting
---
# Coded IFs

Coded IF is essentially a hiding mechanism. The idea is to not show a specific section or node in the event a condition is true. Usually a heavy-handed, last resort approach
 - Useful for something sensitive - e.g. United GoldPlus members should proceed to a tool in a coded if. Other users will cause an error on the tool

# Section and AOP Management
When building AOPs, if something is a highly connected intent or is the same intent, keep it in the same AOP. Typically not a good idea to add complexity in switching AOP into sub-intent.

How you break up sections in AOP V4 really matters for agent performance. Guidelines:
 - Not too many sections because the agent does section loading - every turn requires the agent to load all subsequent sections
 - Not too few sections - Try to hide section that isn't required earlyu in a conversation until later

