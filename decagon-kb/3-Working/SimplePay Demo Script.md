---
tags:
  - kind/working
  - domain/platform
---
Title Slide
first off, I just want to thank everyone for spending roughly an hour of their time walking through the Decagon platform. Before we get started, I did want to really quickly highlight why leading teams are choosing Decagon for their agent customer experience workflows. Typically, I like to break this up into three separate buckets:  
1. How do we build or help you automate real work?  
2. How do we help you test or build safety and scalability into this agent workflow?  
3. How do we help you rapidly iterate over time?  
Based on the conversations we've had over roughly the last month, I thought it would make sense to follow these three core areas:  
4. How do we automate complex workflows? The core idea here is we know that you have a relatively large team and are handling conversation volume with a relatively low deflection rate. Obviously, your agents are spending quite a bit of time in repetitive work that could certainly be automated.  
5. How your agent thinks. This is especially important for engineering organizations that are typically concerned with things like, "Hey, what is it going to take to stand up and build all the integrations here?" More importantly, how do we provide you glass-box visibility and do exactly what this agent is doing at any point in time?  
6. Iteration. Knowing why customers escalate, knowing that this is a critical pain point for you all and that oftentimes you see escalation volume spiking with no real root cause or visibility into why that is.  
Before we move on, I am curious: does anything else jump out on this page, or do those feel like they're the right three things to focus on?  
Okay, perfect. By the way, I will add that, certainly, you all are not alone. We work with plenty of leading teams. As I mentioned, Chime comes to mind, which is an example of an organization that had relatively little in the way of automated agent workflows. Since using Decagon, the Chime team has gone from something like a 30% deflection rate to a 70% deflection rate after a lot of consternation on their side over a very in-depth POC. Going through a lot of regulatory check boxes and making sure that we fit the bill for a highly compliant regulatory organization in the fintech space.  
Before we jump into the demo, I did want to mention one other thing. We are going to spend some time today in the Decagon platform, but I want to present the Decagon platform in what I'd call a cooking stove cooking show-style demonstration. The core idea here is I'm going to first start with the end product, which is going to be a voice conversation focusing on transaction dispute workflows. We are going to work through the individual ingredients that go into building that experience. Finally, we are going to talk about the recipe that puts all that together and how we can affect an effective QA around all that


Voice Demo

Okay, this is the Decagon platform, and as I mentioned, we're first gonna start off with a voice conversation that's gonna walk through a transaction dispute workflow but is also gonna branch off in several different areas as well.  
  
Thank you for reaching out to SimplePay support. How can I help you today?  
  
Yeah, hi. I noticed a transaction on my last bill that I didn't recognize. Okay, let's take a look at that for you. I've pulled up your account from your phone number to verify it's you. Could you share the last four digits of your card and your address?  
  
Sure, it's 1234. Address is 1080 Owen Street. Got it. I see you reached out earlier about a $95.32 charge at Motivet Coffee that you didn't recognize. Is that the transaction you're calling about today?  
  
Yeah, that's the one. I have no idea what Motivet Coffee is. Okay, let's work through that. I've gone ahead and flagged this for our fraud team and opened a dispute. You'll get an email shortly with the details, and you can track the progress right in your SimplePay app because this was unauthorized. I do need to freeze your card for security. I'll be sending a new one. Freeze my card? Good question. Let me explain that your current card will be frozen right away to stop any further unauthorized charges, but I'm sending a replacement card to 1080 Owen Street.  
  
Okay, sorry, how long does that take to show up? I can't go a week or two without a card. I hear you. That's frustrating. The good news is your new card should arrive within 10 business days, and in the meantime, you can still use your virtual card number in the app for online purchases. Online purchases are fine, but how do I make in-store purchases? Good question. Let me walk through that with you. For in-store purchases while you're waiting for your physical card, you can use SimplePay QR codes at participating merchants. Just open your app. That seems really complicated. Can I just use a virtual card and something like a virtual wallet? Okay, let me break that down for you. You can add your SimplePay credit card to Apple Pay, Google Pay, or Samsung Pay right from the app, then just tap your phone at checkout like you would a physical card. Okay, that's helpful. Thank you.  
  
Again, what you just heard was a very fluid conversation with a Decagon agent, specifically starting with the transaction dispute workflow and then branching into all the things that may happen as a result of the resolution there. What you saw was a full end-to-end conversation in which not only did the agent deflect my initial concern but also help provide me guidance on what I should do next and what I should expect. I'd love to get some feedback from the audience: how did that feel, or what are your initial reactions to that?

Ingredients
[[AOP]]
Again, in keeping with the style of this cooking show-style demonstration, that was the end result, right? That voice agent was essentially how Decagon would put together the agent experience. What I want to work through next is what I might call the ingredients or the core building blocks of the Decagon platform that contribute to that experience.  
  
First and foremost, I'd love to talk about AOPs. You can think of AOPs as similar to your SOPs for your existing workflows, but for an AI agent. Instead of a rigid IVR or decision tree that breaks when a customer goes off-script, the idea is your AOPs can let your agent reason, infer, and respond naturally while still following the procedures that you and your team have built.  
  
Let's actually take a look at one of these AOPs. If you recall, we just worked through a transaction dispute conversation. The reason why the Decagon agent actually chose this AOP is that I've identified some entry criteria here, but most importantly, I've defined in natural language the way that this agent should actually behave. When this AOP is selected, I'm going to go through an authentication workflow that you heard at the top there, in which I've identified to this agent how this thing should respond and act. I've even done things like tool calls, leveraging some custom logic and some critical details here.  
  
Most importantly, this is built in natural language to allow the business users (so this would be your ops manager, your head of customer success, and their team) the ability to not only build these things but iterate them over time. We are abstracting from the need to learn Python or custom coding, and the idea is you and your team can iterate and own this process end-to-end.

[[Tools and Integrations|Tools]]
Next up, as I mentioned, Decagon does provide us the ability to create tools. You can think of tools as essentially how the agent can interact with your system: things like looking up a transaction and issuing a refund. Tools can be used to connect the agent directly to your enterprise systems and actually do the work of the agent, especially for folks in the engineering org.  
  
This is where the question of integrations and the like comes up, but the core idea here is that Decagon provides us the ability to build tools within the platform. If you call back to the conversation we just had, one of the tools that was called was this flag for risk review. The idea is I built a tool that understands how to integrate with my systems, flag a transaction risk and a dispute, and issue that workflow. The idea here is I built this tool, and I built that tool call into the AOP to allow it to be called at runtime.

[[Knowledge Base|Knowledge]]
So, alongside AOPs, Decagon also has the ability to build a knowledge base. You can think of this as the agent's reference library. The core idea of knowledge is that this gives your agent reliable, verified answers to common questions that you and your team can put together. They are typically pulled from your own docs, not just made up by a model.  
  
If I were to show some examples of knowledge, if you recall back to the conversation that I just had, one of the questions I asked is, "Hey, how long does that car take to show up?" The reason that my agent knew the answer to that question is because I have this knowledge article here called "Simple Pay Debit Card Shipping and Arrival Time." I clearly identified the fact that a debit card typically takes 10 business days to arrive.  
  
The core idea here is: how can we influence deflections while we can build AOPs that are very dynamic and can handle dynamic, flowing customer conversations? We can back those with knowledge that comes from your own knowledge base to ensure that we're answering questions correctly, but it doesn't require escalation to a human.

[[Guardrails and Guidelines|Guidelines and Guardrails]]

The next core building blocks are a couple of pairs, if you will: the idea of guidelines and guardrails. I always call these two sides of the same coin.  
  
Guidelines are really intended to affect how the agent sounds. This is where you, as the head of CX, can identify your brand voice, the tone, and the way the agent actually interacts with your own customers. Specifically, here we built some guidelines. If you recall back to the conversation we just had, I had predefined the tone, the personality, the language, and localization and dialogue management.  
  
The general idea is that, before my customers are ever even interacting with my agent, what I want to do is determine that brand, that voice, and that tone. What I'm really trying to do is not only influence CSAT but ensure that my brand is referenced and is very clear in the way that this agent is responding.  
  
Secondarily, we have this concept of guardrails. You can think of guardrails as the always-on safety rules for every conversation, so these things are enforced automatically. What I'm building with guardrails is the ability for me to finally define exactly the bounds, if you will, of the way that this agent can operate.  
  
For example, I have a guardrail on financial advice. Specifically, if you recall back to the conversation we just had, I've identified or instructed the agent to never provide a card number over voice and chat. The reason why that wasn't provided is because I built a guardrail that was hit in the event that I actually had called that or user request that.  
  
The idea here is, again, to bound the customer conversation with explicit controls but to allow the AOP and the LLM-based inference, reasoning, and response to operate in a way that is human and is dynamic in nature.


TEST
[[Glass Box|Trace View]]
So that's it for the core ingredients, or the building blocks, of the way that the agent actually operates, right? Those are the core criteria and the conditions that we can define.  
Now, if we go back to the conversation that we've had earlier, one of the things you'll note with the Decagon platform is that, not just do I provide that frontend agent experience? What I'm actually doing is also logging each and every conversation that a user has with this agent across multiple modalities, channels, intents, and the like.  
If we go back to the conversation that we just had, yes, I can follow the transcript end to end to understand and reference exactly what happened. If I go back to some of the issues that SimpleBay had suggested, part of the reason why it's very difficult to determine root cause is that, in the event that I have a heightened set of escalations, if I don't have these transcripts, it's very difficult to go back in time and determine what happened and what is the connecting thread that ties all these things together.  
The core idea of Decagon is that we want to be a glass box that provides you visibility not just into what the agent is actually doing, but more specifically why. For example, when I kicked off this workflow and suggested that I noticed a transaction on my last bill that I didn't recognize, what Decagon did is it went through and first selected the AOP. As we just mentioned, this transaction dispute AOP was actually selected dynamically based upon my question, and here's the rationale. I'm never going to be left wondering why I did the things that I did.  
Secondarily, if you look at something like this particular conversation, we went back and looked at the previous job. If you look at the point in that conversation in which we actually escalated to the fraud team and opened a dispute, one of the things you'll note is that I can look at the actual logs here to identify exactly what happened. There are a number of tools that were called, even that tool that we just looked at, this flag for risk review. I can even identify the specific inputs and outputs that went into making that decision.  
The other thing that I'll suggest is that, as I'm asking questions like, "Hey, how long does that car take to show up?" we actually have specific references to the knowledge articles that have been used to answer that question. Again, this is not only fully auditable, but it provides a glass box experience in which anything that the agent is actually doing can be leveraged and identified in real time.  
The other thing that we can actually identify is, along that AOP:  
- Where are we?  
- Which step have we actually completed?  
- What's next?  
- How is this conversation actually progressing across AOP?  
The other thing I'll mention, if we zoom out a little bit, is that, from an architecture standpoint, the way that this operates is that Decagon contains what we call a supervisor model. The idea of this supervisor model is that, on every single turn of this conversation, when I get new input from a user, what I'm actually doing is:  
1. Inferring intent: trying to understand what they intend to do and which of those AOPs are the best match.  
2. Enforcing guardrails and potentially rewriting their queries.  
The architecture allows me to use multiple models oftentimes simultaneously to not only decrease latency but to ensure that we're actually handling the intent specified and we're answering that question as quickly as possible in the way that a user expects. The idea here is that not only is this going to help you with problems like that escalation volume issue, but what it's really going to do is help further clarify the way in which your customers are interacting with your agents in general.

[[Simulations and Evals|Simulations]]
now, on the QA front, there are several things that Decagon provides. As it relates to testing, we strongly believe that testing needs to occur before, during, and after each and every conversation.  
  
In terms of what happens before a conversation, imagine the Ops Manager and your head of CX are working with their teams to actually build and iterate on these agents and AOPs over time. One of the things that Decagon provides is this concept of simulations. You can think of simulations essentially as building a set of ground truth expectations of the way that an agent should operate that I can test against.  
  
For example, I have a simulation here for support ticket escalations. What I've really done is I've identified a simulated user intent where the agent is going to leverage an LLM-based initial query or prompt, and then I'm defining exactly the way that I expect the agent to respond or to return.  
  
The core idea here is that, before this ever hits live traffic, I can actually simulate the user response and ensure that, hey, this validation is passing and this simulation is running as expected. Now, when you couple this with the idea to version the agent or version your workspace, what this allows me to do is branch off my logic, make some changes, run some simulated tests against this, do that unit test ground truth analysis, and make sure that the agent is operating. What I can actually do is test things like the lift in CSAT or deflection rates as I'm making changes to ensure that, when this hits live production traffic, I can obviously identify the way that this is actually going to affect the user experience.  
  
The intent is I want to increase your CSAT and deflection rates, but also, with this versioning process, what I can actually do is split traffic. If you introduce a new version to production, we can actually split traffic and issue something like 5% to 10% of live conversations against a new iteration of your agent to ensure that we understand not only how it's going to affect your user experience but, most importantly, whether it is ready for prime time. When we talk about testing before an agent is even released to the wild, that's a big part of it

[[Watchtowers]]
okay, next, let's talk a little bit about the way that we can test or validate agent responses during agent execution. Live during conversations, Decagon supports this concept of watchtowers. What a watchtower is, essentially, is quality management for your agents, but run against 100% of your agent sample or 100% of the sample conversations.  
  
I like to think of this as an LLM as a judge-based inference on your agent responses. If you take any of the watchtowers that have actually already been built, this one, for example, which is looking at account lifecycle signals, essentially, we've defined this watchtower to measure conversations where customers have signaled that they may be leaving. The way I've done this is I've defined a rubric that describes all the scenarios that might infer things like cancellation intent or switching to a competitor, and then I've just asked Decagon to basically classify conversations into these buckets.  
  
What I'm actually getting is real-time visibility on how my customers are actually interacting with the agent that might actually affect the way in which our customers are going to be experiencing the brand going forward. Again, when we see escalation increases over time, one of the things we can look to is watchtowers as the kind of the precursor or the root cause for why that's happening. In this case, I'll give you the example where, hey, we've identified that network effect pressures or product fit concerns are key drivers in the potential intent for our customer to actually switch providers. Not only is that a good insight, but it's a proactive insight gained from real experiences with real customers

Insights, [[Duet]], and Closing
And the final thing that I'll talk through in terms of testing is testing after the fact. Decagon does contain quite a robust suite of insights and analytics that helps track behavior over time.  
On our agent performance dashboard, we have things like deflection rate training. We also have things like what's driving that deflection rate. What we're able to pull here is a combination of two things:  
- Insight tags are provided by you and your team. These are the ways that you're classifying the hierarchy of conversations. For example, under my payment and transfer issues, I have a set of subcategories that have been defined by your team and are dynamically applied to a conversation.  
- Decagon is doing what we call intent tagging. The idea of intent tagging is that this is a dynamic, LLM-driven set of categories that also infer the way that customer conversations are unfolding. For example, there are a lot of conversations around the need to resolve a failed or declined payment, which also has its own set of subcategories.  
The combination of these two things really helps outline the way in which your customers are not only experiencing the brand through your customer experience but also the questions and the concerns that they're coming to you and your agent with.  
One of the quick things we can point out on this deflection rate visualization is: let's say I have a big dip in deflection rate on 7/2. Historically, we've seen this thing increase pretty steadily over time, up to something like a 76% deflection rate in the most recent reading. On 7/2, this, for some reason, quickly dipped to something like a 62% deflection rate.  
One of the things I can do is investigate why that happened. Certainly, I can dive into the platform, look at conversations from that day, and investigate this issue.  
More importantly, I did want to introduce what I might call the head chef of the Decagon platform, which is a part of the product we call Duet. You can think of this as kind of your AI copilot or Claude code for Decagon. One of the things I can do is ask it, in very plain text, to investigate the dip in deflection rate on 7/2 and provide me with five sample conversations that make up this sample.  
What I'm really trying to do is:  
1. Get to the underlying root cause as quickly as possible to understand what is potentially leading to this deflection rate. Do I have any core insights that I can pull from this?  
2. Do my own unit testing, go through and sample, and do some spot checking on some of these core conversations.  
The idea here is that not only do I have visibility into the data itself, but especially for folks in the Ops Org or the CX Org, this is the problem that you're having today. When you see a heightened set of escalations, it's very hard to understand why.  
The introduction of Duet as a copilot for analysis and investigation is hypercritical. The other set of workflows we can actually track are things like build workflows. In this scenario, I can also ask you a question like, "Look at all my conversations and identify recent gaps where we're missing a piece for common intents."  
The core idea here is that I'm trying to identify gaps within my AOPs that might uncover intents that a lot of users are looking for. Again, when I get to this concept of constant iteration and that build-test-iterate cycle, what I'm really trying to do is decrease the amount of time that my agent takes to iterate on the next version of the next cycle.  
What's going to happen here is that not only can I get some insight on what those gaps are, but as a follow-up, I can just ask Duet, "Okay, perfect, build that AOP for me or build those simulations for me." The whole idea is that, of course, you and your non-technical business teams can go ahead and build all the components we talked about today in natural language. More importantly, you can scale this build by actually leveraging Duet as an in-platform build tool that can build those things for you, and you and your team just become spot checkers and essentially the orchestrators of this platform.  
Today we really did talk through three core problems:  
3. A chatbot that can't handle real workflows.  
4. Obviously, you and your team are spending something like a third of the time on repetitive tasks.  
5. No visibility into escalation spikes.  
Hopefully, through the course of this cooking show-style demonstration, not only have we shown a real example of a real voice conversation, but we actually dove into the building blocks of how we support things like allowing this chatbot to handle real-life dynamic workflows. We've obviously uncovered how automation can help solve the problem of the repetitive nature of agent conversations. Just recently, we've talked through how we can use Duet, Watch Towers, and Insights to actually support visibility into things like escalation workflows.

---

## 🔗 Related in this vault

> ℹ️ The polished **SimplePay cooking-show demo script** (renamed from `Demo Cert.md`). The demo-prep outline lives in [[Demo Prep Skeleton]].

The canonical demo narrative — "start with the finished dish (voice call), then the ingredients, then the recipe (QA)." Each section maps to a concept:

**Ingredients:** [[AOP]] · [[Tools and Integrations]] · [[Knowledge Base]] · [[Guardrails and Guidelines]]
**Architecture:** [[Supervisor Models]] · [[Multi-Model Cascade]] · [[Glass Box]] (Trace View)
**QA (before / during / after):** [[Simulations and Evals]] · [[Watchtowers]] · [[Duet]]
**Outcomes framed:** [[Deflection]] (Chime 30→70%) · [[Escalation]] (the three pillars: automate real work / safety & scale / rapid iteration)

**How to run it live:** [[Iterate-Live Demo]] — the third pillar ("rapid iteration") is the one you can't assert, only demonstrate: ask the room for one criticism each, then fix it in front of them. [[Hands-On Product Access]] is the follow-through.

**Compare the real calls:** [[Sutter Health - Decagon Presentation and Demo for Jerry]] (same motion, live, healthcare) · [[Demo Prep Skeleton]] (the prep skeleton)
**Foundational context:** [[cx-infrastructure-guide]] · full map at [[Home]]

## My take
<!-- Which "ingredient" lands hardest in a live room? Where do you deviate from this script? -->

