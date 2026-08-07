---
tags:
  - kind/literature
  - domain/platform
  - domain/cx
---

**Date** - 7/17/2026

**Recap**

Mike, Aaron and Laura from Decagon discussed their AI-powered conversational platform with Jerry, highlighting its ability to create a flexible AI layer above existing systems for outbound voice and other communication channels. Jerry expressed interest in the platform's modern approach, speed of implementation, and potential to improve patient experience and operational efficiency, particularly in contrast to Epic's offerings. The conversation concluded with Jerry feeling the meeting was highly productive and that he had received the information needed to move forward with internal assessments and potentially sponsor a third-party solution.

  
**Key points**

1. Desired Outcomes: Jerry seeks to understand Decagon's solution, its fit into their existing tech stack (Hiro, Sierra, Epic), and to derive a roadmap for multimodal engagement, while Decagon aims for Jerry's sponsorship to engage more stakeholders.
2. Vendor Landscape: Jerry expresses concern about vendor proliferation, highlighting their "Epic-first" bias but acknowledging the need for orchestration across systems and the potential for modern, third-party solutions.
3. Decagon's Approach: Decagon emphasizes its ability to act as an AI layer above existing stacks (legacy and modern), offering quick deployment and natural language agent building without requiring rip-and-replace.
4. Voice Demo & Capabilities: Aaron demonstrates a conversational voice agent for appointment scheduling, showcasing its ability to handle interruptions, switch intents, and use plain English operating procedures.
5. Model Architecture: Aaron explains Decagon's model cascade, using fine-tuned small language models for intent detection and a combination of GPT and open-source models for response generation, with continuous optimization and client model choice.
6. Guardrails & Compliance: Decagon employs real-time "supervisor models" (detect malice, degraded output, hallucination detection) at each conversational turn to enforce guardrails, prevent medical advice, and ensure compliance, with pre-built healthcare configurations.
7. Testing & Simulation: The "Duet" assistant facilitates analysis of conversations, identifies improvement opportunities, and generates bot-to-bot simulations for testing agent workflows, including regression testing for new versions.
8. Multimodal & Workflow Orchestration: Decagon's platform supports all channels (voice, chat, SMS, email) with shared memory, and offers campaign management and automation tools to orchestrate broader workflows, integrate with external systems via APIs, and manage data.
9. Differentiation from Epic: Jerry's primary challenge is justifying a third-party solution over Epic's evolving capabilities, requiring a strong business case highlighting urgency, superior quality, and specific use cases where Epic may not meet needs.
10. Next Steps: Jerry will conduct internal assessments and build a story for a third-party solution, while Laura will follow up with a business case and explore Epic's AI roadmap at UGM to help Jerry with his internal narrative.

  
**Next steps**

- Mike will share the recording with the transcript after the meeting.
- Laura will come out to San Francisco to meet with her team in person the week of August third.
- Jerry will email Laura and Suryan to coordinate a meeting in the office.
- Laura will send a calendar hold to Jerry for a tentative in-person meeting on Thursday, August 6th, from 3 to 4 PM.
- Jerry needs to continue internal assessments of current situations, gather more specific use cases, and tell an internal story about what they are doing and how.
- Laura will help Jerry frame the business case, including dollar figures, revenue generation, and cost-cutting assumptions, and can sync on internal conversations next week.
- Laura will meet with Carissa and the AI team at UGM in Madison to have deeper chats and understand Epic's AI capabilities.
- Mike will send follow-up materials to Jerry.
- Mike will champion getting Ashwin, Jesse, or Bihan to speak at Jerry's Product Tank SF event.
Sutter Health - Decagon Presentation and Demo for Jerry

Mike Orlick with SUTTER TRACY COMMUNITY HOSPITAL, Sutter Health
Recorded on Jul 17, 2026 via Google Meet, 1h 9m



Participants

Decagon
Mike Orlick, Strategic Account Director
Aaron Argyres, Senior Solutions Engineer, Strategic
Laura Vang

Other
Jerry Young



Transcript

0:00 | Jerry
I'm on mute. 

0:05 | Jerry
Thank you. 

0:10 | Jerry
Good morning. Good. 

0:12 | Mike
Morning. 

0:17 | Mike
Can you all hear me? Okay? Awesome. Happy Friday. I gotta see… if we could turn the volume up on that. Jerry. Are you, I know in our last call, you said you were good with the recording, given we all have failed to keep up with our note taking skills. Are you cool with us? Keeping? 

0:40 | Jerry
It in it's required because I have note taking skills. So thank you. If you could share the notes or if I have access to it after the meeting, that'd be great. 

0:49 | Mike
Yeah, of course. And after our last meeting, I think I shared the whole recording with you. Is that okay? Or do you want it in like a doc format transcript? 

0:58 | Jerry
As long as the transcript comes with the recording, it's fine. Yeah. 

1:02 | Mike
Okay. I know everybody's got a different learning style, right? Whether you want to hear it, see it, feel it, do it, you know, or read it? 

1:10 | Jerry
For this one, for sure, the recording since we're going to demo, this one's very visual versus last one. Yeah. So, yeah, thank you. 

1:16 | Mike
That's great. Awesome. So let's hop in just a reminder. You got a chance to meet myself, Mike, I'm your strategic account director, Laura leads our healthcare practice, and Erin is my technical partner in our conversations with our strategic accounts. Really helps us walk through the demo and answer any of the technical questions before we get started today. We have you for an hour. Is that still accurate? Yes. Okay, great. Thank you. Just. 

1:42 | Jerry
fyi, Laura, I was hanging out with suryan last night in the last couple days. He was actually, he's returned to office. So he's in our offices two days a week in San Francisco, nice. 

1:53 | Laura
My God. Great. That's awesome. I don't know if I had shared this, but I'm actually coming out to San Francisco to meet with my team in person the week of August third. So if your return to work days overlap, it'd be great to meet in person. We do a lot of Salesforce park walks, cool. 

2:09 | Jerry
Right. Well, we're right there. So typically Wednesdays Thursdays is when we're in the office. So, and suryan's gonna be here Wednesday, Thursday, so you should email us all. 

2:17 | Mike
Very cool. I unfortunately will not be in town, Jerry. I'm gonna be in Maine with some family for the week, but I think you've got the right audience in Laura. Well, cool. I guess just before we jump in, Jerry, and we've prepared some content. It's a little overlappy with what I shared with you. So some of it we'll go through kind of quickly. But for you desired outcome of today, what would a successful meeting be like for you here? Jerry? 

2:48 | Jerry
Yeah. So as a reminder, I'm trying to form, I mean, overall general understanding of the capability your solution. But as a reminder, I'm kind of working in my mind what might be, and when I say strategy, I don't mean big capital S, it's more like what are we doing with, outbound voice? If you remember when I said voice, I really mean multimodal engagement. What are we doing for that? What's… you know, what's the best practice? What's working? What's not working? Realistic practical, start deriving a roadmap for us, understand how your solution fits into our context and stack because that's always a big question. We don't want vendor proliferation. Just to be super honest, we have Hiro, as I mentioned in the contact center, we have Sierra doing a use case for two. So we have one older and one more modern. And then epic is coming out with all their stuff too. So this is why this, so I can't you know, you're on the vendor side, I can't promise anything's gonna come fruition for these, but I'd rather hear about these solutions super practical. Where do you start? How do you get going? All those things cool? 

4:04 | Mike
Sounds great. Thank you for that. It makes a ton of sense. 

4:08 | Jerry
And definitely see the product as you guys. 

4:10 | Mike
Mentioned. Yeah, yeah, of. 

4:11 | Jerry
Course. 

4:13 | Mike
And then just to kind of share with you a desired outcome for us at this meeting would of course be getting you excited, your sponsorship in bringing more people into the fold, seeing decagon, you know, understanding what a stakeholder committee or group would look like. They would have to evaluate, you know, what we do. So I think if that sounds like a fair desired outcome, you know, from our side, you know, again it's up to us to really compel, you know, and from your side, I think that's also very fair for us to make sure we're sharing. You know, what we're capable of. I think we can go ahead and get started. Is there anything else I'm not thinking about that you might want to share? 

4:55 | Jerry
I guess, you know, in your conversation, the differentiators, right? Between epic, Sarah… and maybe Hiro, I'm less maybe between Sarah and yourself, the more modern ones. 

5:11 | Mike
Yeah, that sounds great. And absolutely can dive into some of the comparisons there. So let me know and we'll just do about probably 15 minutes of content… you know, maybe a little bit longer depending on the dialog here. And then, and then we can jump into the demo with Aaron. I just wanted to recap what we've heard. I'm going to leave this up here for a second Jerry for you to read through versus me going verbatim. If you could take a look at this, let me know when you're done and let me know if you think we've captured it or if we need to add anything or edit. 

5:59 | Laura
Thank you. Yeah. 

6:04 | Jerry
This looks right. The one thing we, in your second main bullet point says point tools cover only their own slice that's true shared patient context. Yeah. I mean relative to their use case. So if they're scheduling, they certainly see the patient scheduling. But yes, they're not, they're built. They're integrated on purpose and. 

6:26 | Mike
Roughly 50 percent conversion in my chart today. Was that accurate? 

6:32 | Jerry
I think that's right? The one statistic that I know is right, is that we have like of, no, I think it's actually, so I've heard 86 percent, but that may be of primary care versus every patient that I don't know for sure, but we have a very we've considered that we have a, very high engagement rate across my chart. 

6:51 | Mike
OK. And then that's helpful. Thank you. And then from a strategic priority perspective, you know, I think we heard a little bit about, you know, unifying an agent, you know, an AI layer that your team can own, but it also kind of sounds like if there's a world where you have one or two agentic AI vendors that's okay, and possibly preferred just from a, you know, partnership dependency standpoint, you know, or, you know, being able to, you know, make sure you have a couple of different, you know, organizations to work with on the AI front, but you're not, are you trying to consolidate in this, you know, consolidate this effort into a single AI vendor or do you prefer to have a couple of different partners on that side? I. 

7:46 | Jerry
Think answering that question is part of the strategy itself. Why would we, but having said that the biases, right? As with almost any large epic customer and we are probably one of the most partnered with epic. We're epic first, we're not epic only, but we're definitely epic first hard leaning towards epic only as a first move, which then itself makes you wonder, well, why would you have a garden of solutions if they look overlapping it's? 

8:12 | Mike
Yeah, right. 

8:13 | Jerry
Duplicative cost, duplicative maintenance. So the leaning is going to be naturally not just because of both. I think in general, you know, simplicity and reduction in multiple reduction in point solutions. But if there's a very good reason, then there's a good reason. It just has to be on its own business case at that point. Yeah. 

8:33 | Mike
Well, it's I mean, you know, whether it's us as a vendor or what we all are seeing in the news. And I'm sure what you're feeling given your role and purview, it is kind of fascinating just to think about what the world the future world of technology use across any organization, enterprises, or healthcare organizations should look like, right? Whether it's the continued, I think there's an element that will be the continued heavy deployment stuck in a vendor relationship for many years and heavy dependency. And then there will be opportunities, you know, for faster to deploy AI companies to be able to be put in place not just quickly but also not have the sort of long term technical debt to have to make a, you know, and keeping you from being able to make switches and whatnot? 

9:26 | Laura
Yeah. And maybe that's like one opportunity just to like kind of start dropping small differentiation tidbits for you. Jerry like a couple of things that we pride ourselves on is our team is excellent. It's kind of forward deployed model where we're bringing best and brightest who've actually done specifically healthcare consulting within Bain Mckinsey, the likes to really kind of lean into the projects. And then additionally our kind of engineering folks who are driving a lot of this work. They're ex epic and bi team. So the level of depth that we can go into to make these integrations work, the experience that we have building out these integrations, it's there to bear. 

10:03 | Mike
And then Jerry, just on the right side of the screen. And then I'll come down to the future state to validate section. But on the right side of the screen, this is what we're hearing from others in the health system world. Any thoughts on these items? Are these relevant to you all? 

10:25 | Mike
In the dark blue section? 

10:27 | Jerry
Yes. I, just because of AI, I'm a slow reader. 

10:30 | Mike
Too now that's right? That's. 

10:32 | Jerry
right. I do almost everything conversational. Now. It's kind of nutty. Yeah. 

10:36 | Mike
I'm just trying to work the different sides of our brains today. That's. 

10:39 | Jerry
right… buyers want an AI layer above the existing stack, not rip and replace. Can you explain that one a little bit? 

10:48 | Mike
Yeah. So… and we're going to get into sort of the architecture of decagon here shortly, but if you think about what we are capable of doing nowadays, whereas maybe perhaps in the past it was, hey rip and replace your. So we've got epic for some up and coming healthcare specific SaaS product or on premise product rip and replace your Salesforce for some new CX or CRM system. And what we're seeing in the agent world as I'm sure you're kind of thinking about this is as opposed to this having to be something that is embedded into a legacy software product or that has to force a replacement of a legacy software product because you want a more modern experience. But you've had challenges with that legacy solution and you're thinking to yourself it's not gonna fly, you know, with this agentic world, decagon can actually sit across both more modern as well as legacy tech stacks to create, this layer of engagement and agent experience that will have user memory, every patient, every customer who interacts with our chat, voice, email, SMS, in app experiences will have user memory across any of those communication channels. And regardless of the tech stack that sits below it. So I'll give you, I got to there's. A big logistics company we're working with and part of their organization handles drivers and dispatch. The other part of their organization handles customer journeys. One's on Genesis. The other's on RingCentral, they want AI, they don't need it. They want agentic AI, one's being pitched by ring's, product one's being pitched by Genesis. But now with decagon, they can have us sit on top of both of those CX systems. They don't have to change from Genesis on Prem to cloud right now, we can handle both. So it's more of like somebody who's flexible who can provide that agentic layer without forcing underlying technology changes. Any other? Thank you for that. Yeah. 

13:03 | Jerry
Nope makes sense. So. 

13:06 | Mike
This would be fairly relevant. I would guess, I mean, it's what we're hearing from a lot of others in the space. 

13:12 | Jerry
Ours is within the context of, I would say our posture is slightly eschewed very much like you said, the epic first we're kind of source system first. It's like if the roadmaps are there, if the data is there, but we do recognize that you do still have to orchestrate across them. I'd say yes to what you're saying, but there's still always that heavy bias like, well, maybe you just pick the one that's the biggest in the middle and make that one the orchestrator versus sprouting a new one. Take one of them vertically up and sprout across anyway. That's a conversation, not a decision. 

13:49 | Mike
100 percent. And then I think all of that will come back to differentiation of what we do versus what somebody who's building an AI directly into the underlying stack is trying to do. 

14:02 | Jerry
That's right? 

14:03 | Mike
Which kind of takes us to, I'll assume that you've got a chance or if you can for a second, take a look at the future state to validate here as you're reading through that, you know, one of the benefits to our work and I'm sure you see this probably with other AI companies is you can actually get in the product very quickly. It does not have to be, you know, eight month evaluation of talking about your business processes, only to ask you for a 3,000,000 dollar implementation fee to get into the product. You know, we can really help clients even of your size and of your regulatory landscape, be able to just jump in the product, quickly, see what the difference is and decide if that's a partnership that is worth exploring, make sense? 

14:52 | Jerry
Makes sense. And I would just say we're open to, I know it's weird to categorize it as outbound versus inbound. But the contact center is doing their thing. Yeah, outbound use cases, definitely care, gap closures, post discharge, those things. But anything that can help improve patient experience, patient access, improve patient outcomes, embed in the cost curve. Yeah, could be prep calls that go out before colos, for example, right? If it reduces no show rates, you know, I don't know how much of a issue we have there. There could be outbound imaging access calls, right? Whatever it is, yeah. 

15:32 | Mike
That's exactly right? I mean, that's what, you know, one of the things I get most excited about this world is let's work back from any outcome you're trying to achieve. And let's figure out touch points and the people processing technology involved in those today. And let's go, you know, show you what an agent experience in decagon can look like to drive to those outcomes. And. 

15:55 | Laura
Jerem, I mean, just out of curiosity like the early work that abridged did with Emory, like our partners in building out those business cases was very heavily with the data and analytics group. And then the informatics fellows actually, who were leaning in to do this kind of strategy work. So if there's a model that we can kind of replicate in building out not just finding those areas but then specifically building cases in each of those, it'd be a place we're happy to lean into. Thanks. So. 

16:23 | Mike
We put a couple of use cases in here just to get the wheels turning. Jerry and I'll send this content over to you after our conversation, but definitely thinking, you know, along the same lines, anything from the pre… visit during visit, post visit, anything that is admin, heavy work that we can take off of your caregivers, give back the time so they can actually be with patients and make that follow up more efficient… specific to your guidelines and branding. So that every communication is exactly what Sutter is looking, you know, looking for out of that outbound dial like we're happy to go down that path. I shared this with you in the follow up deck. I don't know if you got a chance to review that, but just some great quotes from a few of our healthcare customers across simple practice, spring, health and aura. Are you an aura ring wearer? Nah, I'm an old school garmin Guy, nice big watch, the garmin watch. Yeah, yeah, yeah. My father in law is a ultra marathoner and he loves his garmin watch. All right. So just real quick. And then two, three minutes and I'll hand it to Aaron. So one of the key differentiators between us and what you see elsewhere in the marketplace, Jerry, is that, you know, we were built from day one to be a transparent easy to play easy to build agent experience that relies on natural language to build AI agents and not, you know, coding through an SDK and, you know, a black box experience which is what we see others in the space typically consisting of. Ultimately, if you go down that black box path, what we tend to see is, you know, your costs increase over time. The TCO scales much faster and much higher because you're either relying on your own engineering resources, your vendor engineering resources, or your third party SI resources. You're getting into a queue. You're having to, you know, write up sows or, you know, await your vendor or SI's you know, time with decagon. Our goal is to give product owners, operators in the CX or member experience world the ability to actually build these agents with natural language. It's literally like taking your human standard operating procedure, docs and uploading them, copy, pasting them into decagon, getting the baseline for your agent. And then, you know, hill climbing from there, based on the reporting and analytics you get from what's going on in our simulations. So that's the layer. So we have agent operating procedures that sit on top of your knowledge base and all the tools and systems you're using like epic or Genesis or five nine and, you know, from there, we can have, you can decide what kind of communications that aop should be engaging with across any of these channels. So by all means we start with voice, we can start with outbound voice specifically. But then as you get used to and appreciate using the platform and, you know, obviously the world is your oyster and how you expand it out to other channels within the platform which Aaron will show you today. We have an AI assistant called duet, which has actually made not just building but iterating on CX agents incredibly fast and easier than what it has been in the past. And this is another differentiator for us. We were certainly first to market with the concept and the product, but, you know, I'll hand it off to Aaron here in a second to show you any questions on how the product's built before we get deeper with Aaron. Okay with that? Just in the interest of time I'm going to actually Aaron pivot here and hand it off to you. We've got 40 minutes here left and I want to make sure that Jerry gets a chance to dive in with you. The last thing I'll just leave you with here, Jerry is from an Roi perspective and, you know, we think there's a huge opportunity to help you all, you know, if you just think about the number of patients you all serve, the number of communications that, you know, might want to go out across each of these use cases. And then ultimately, the dollar impact that we believe that could make for Sutter's organization, it'll be significant. This is just an illustrative business case. But obviously, we would, you know, fine tune this with your help as things go along? 

21:06 | Aaron
Any questions before I hand it off to Aaron then? 

21:09 | Jerry
Nope. Awesome. All right. 

21:12 | Aaron
Awesome. Let's jump in. And maybe while I pull this up, Jerry, I'd love to hear knowing that you are now familiar with pyro Sierra, some of the other products on the market and some of the implementations that have been done at Sutter, I'd love to know any particular pain points or things that you guys maybe are desiring to implement out of those solutions that you haven't seen so far just so I can touch on them in the walkthrough… so. 

21:43 | Jerry
I'm not super familiar with hyrule but everything I hear from it is that, you know, it was a legacy system. They're trying to obviously adopt AI, but it is everything I've heard is it's still kind of more old school chat body where it's more deterministic here's, my list of 97 topics, translate them one by one. So not really generative AI Sierra. I've not built on it myself. I've looked at it and played with it. It looks like the builder actually is it's pretty powerful. It's complex but it's still to some degree low code. It's fairly low code, no code. I just have not played with that. I've actually firstly never and I need to do this is actually heard the voices but I've heard enough voices. I'm not that concerned about it. We only have it for one use case right now, which what I don't know is it's relative performance. I don't think it's the performance of it. I think we picked a super complex use case because it's for an elderly population that's trying to do technical support with things like BP cuffs that's hard for anybody over the phone, not because of the technology itself. Yes. 

22:55 | Aaron
That makes total sense. And really part of what Laura is building through our healthcare vertical here is not just helping us build amazing CX agents for healthcare use cases, but actually figuring out what's the timeline for scheduling those use cases over time and crawl walking and then running towards more and more complex use cases so that your members are really being served across. But with that, I'm going to jump into the demo, show you how everything works in decagon. So decagon's platform allows you to build and then simulate or test with synthetic agents, how those conversations are going. And then ultimately, once those agents go out into the wild analyze their behavior so that you can improve conversations that maybe aren't going perfectly and what we believe the future of this is and it happens through what we call autopilot is essentially an agent reading over every interaction that your members have, and proactively providing suggestions to both your CX and engineering teams about how to improve those conversational flows, to up your deflection and csat over time. Before I get into actually how we build agents in decagon. I'm just going to give a voice call so you can hear what the voice sounds like. This is obviously an illustrative example and we'll go into actually how we configure the agents afterwards. So with that, I am going to pull up the voice profile. I'm going to give my phone number. 

24:40 | Jerry
Not daring enough to give it my phone number. 

24:43 | Aaron
That is something we can certainly do at some point. 

24:47 | Jerry
I'm just teasing keep going… Jerry that's all part of the follow. 

24:54 | Aaron
On process… you guys are hearing that, right? Yes. Hi, there, this is Sutter health calling on behalf of your doctor. Is this Aaron? Yeah, this is Aaron. Good to hear from you. Aaron. Let me pull up your information real quick. Aaron. I'm an AI assistant calling on behalf of dr Sarah thompson at Sutter health. She'd like you to come in for a follow up visit after your knee surgery on July second at Sutter medical center in Sacramento is now a good time to talk about scheduling that appointment. Yeah, I've got like five or 10 minutes now, if you can make it quick. Got it. I'll keep it quick. Let me check what times are available for you. Here are three options with dr thompson, Tuesday July 20 second at two P. M, Thursday, July 20 fourth at nine a. M or Friday, July 20 fifth at 11 30 a. M. Which one works best for you? Are you sure that I need to come in for this? I've honestly been feeling pretty fine after my surgery and like I'm pretty busy this week. I'm glad to hear you're feeling good after the surgery. I want to be upfront though I'm not a clinician so I can't really speak to whether the follow up is medically necessary. Dr thompson did recommend it and it's pretty common after knee surgery, so she can check on your recovery. That said it's ultimately your call, would you like to go ahead and pick one of those times? Yeah. In that case, okay. I understand. I can do that Tuesday time. So you can go ahead and book that for me. Tuesday it is. Let me get that booked for you. All set, Erin, you're booked for Tuesday July 20 second at two PM with dr thompson at Sutter medical center in Sacramento. Your confirmation number is SUTTER2 zero two six eight eight four two one. You can also find all the appointment details and any pre visit instructions in your mychart portal. Do you have any other questions? Yeah, I actually tried to get into my mychart portal before this to go check, but I wasn't able to do it. I can't get into my password. Could you point me in the direction of how to reset that? 

27:21 | Aaron
Give me a moment. Sure thing. You can reset your password by going to myhealthonline sutterhealth, org, slash password reset that'll walk you through it securely. If you run into any trouble, you can also call the, my health online help desk at eight, zero, zero, four, seven, eight, eight, eight, three, seven, option three weekdays from seven a M to seven P. M. Anything else I can help with? Give me one sec. I'm just pulling that up. Okay. Yeah, I see that now. Okay. That's great. Yep. I think that's all I need. But thanks for scheduling that and I'll see the doctor in a couple days. 

28:02 | Aaron
So that gives you a very brief idea of a voice experience in decagon. I think the things that I'll call out is one obviously a much more conversational experience than your legacy tools. So, I'm able to interrupt the agent or interject, I'm able to switch between different intents within the call. So, for example, you know, if I ask about, okay? 

28:33 | Aaron
So, I'm going. 

28:47 | Aaron
To part, go ahead and pick one of those times of decagon's model is being able to flexibly move between intents, because what we find is many conversations don't just follow one particular set of questions. The other thing that you'll note is that this operating procedure that the agent was going through in this follow up outreach is written in plain English. What this allows you to do is quickly configure these experiences. What we've found with many of our enterprise customers is that actually going live means configuring many different workflows. And the bottleneck is often how quickly can I build all of these and test them? As you probably know, generative AI agents, they are a little bit finicky. And so, you know, being sure that the agent is actually going to follow the procedure that you want every single time requires some amount of iteration as well as the ability to simulate many conversations so that you can actually be sure of the result. And this has really been one of our differentiators. I know with some of our customers, we've gone from essentially zero percent automation to 50 plus intents or workflows, and 60 plus percent automation or deflection as we call it in a matter of weeks. And that has a lot to do with these operating procedures being so easy to write and which I'll go into shortly, the ability to write these operating procedures using an assistant which allows you to do things like upload standard operating procedures and then have them translated into our language, which again we call the agent operating procedure. I've been talking a lot just want to maybe pause and Jerry get your reactions both on the voice call. And then what you're looking at here with kind of the operating procedure configuration. 

30:50 | Jerry
Yeah. So the voice call was great, very consistent with ones I've seen in the past. I've deployed myself. I'm looking through your builder. I like it nice and clean. What does the, I saw at the top when you scrolled to the top? What does all channels? There was a drop down that said all channels, what does that do? Yeah. 

31:12 | Aaron
So we can easily configure this agent to be a chat, voice, SMS or email agent. And then also to be able to cross through those modalities and if you would like retain information across them. So you'll see our user memory system here says that across maybe three or four interactions, it should remember my scheduling preferences but not to remember medical symptoms. And so this allows you to kind of create that longitudinal picture of what the agent should retain between conversations and across different channels. 

31:48 | Mike
Just a thought on that Jerry. I mean, would that be relevant to what you're thinking about or important to how you're thinking about wanting to deploy an outbound voice agent? 

32:00 | Jerry
Yeah. Like I said, I use voice for shorthand for multimodal. So definitely after that memory across things for sure, makes a lot of sense and being able to prescribe what type of memories is super helpful. So things I was thinking about as you went in, maybe you could just touch upon them, Aaron, I'm thinking about what voice models you're using, are you text to speech? Can you do directly speech to speech? Are you doing text to speech? I'm thinking about for example, when it did the urls and numbers, I had a lot of difficulty implementing urls and numbers, then I stopped building it myself. So I'm interested in how you're going over those things both in terms of speed and responsiveness. A lot of it's model based I saw on your slides. You're doing fine tune models, what are you fine tuning in the provider health care space? That's interesting to me? Looking at the, you know, what models are you using both for the voices and the generative ais? I'm interested in how you're doing those things. I'm interested in seeing your tool calls and API config screens. And I would love to see your evaluations and monitoring both from a development standpoint and ongoing. So, and that duet thing sounds duet. Makes that makes sense to me. I don't need to see duet so much. I'm interested in seeing your, that agent, that ongoing monitoring agent you spoke about, which is the supervisor agent. And the other thing is, can you have agent to agent calling as well awesome? 

33:29 | Aaron
Yeah, I'll touch on all of that. Let's start with just going into the model architecture and how the response is being generated. So you can see here's the conversation we just had. Obviously, you get everything from the recording to the transcript summaries and resolutions, a detailed audit log of every single tool, agent operating procedure that was called within the context of the conversation. But then further, you can actually go to what I would call like a forensic level of detail for each individual message. So you can see here we can see exactly where the agent is in the particular operating procedure, where what steps it has already followed within the conversation, the entire prompt… and then some of the models that we're actually using and calling throughout the conversation. So you can see within here here's our flow and all of the models that are being called, I'm going to try to summarize it, which is we essentially start by running an intent detection model and rewriting the query based on the user's intent, which is then used to map to a playbook which is like our agent operating procedure. So in this case, I've forced the agent to use the outbound procedure which is typically how we do outbound calls. So it selected this playbook of healthcare follow up outreach. Up until this point, all of the models that are running are small language models. They're fine tuned by decagon, mostly off of open source models. You can see quen here is one of them that we fine tune and we use these smaller models because they run a lot faster and so they allow us to do things like intent detection in a matter of milliseconds… because we are going to need that before we do the next part of the cascade which is generating the actual agent response. We use a variety of models for the end agent generation combination of gpt as well as some open source models like glm, part of the benefit of decagon is a we. 

35:55 | Jerry
Are. 

35:56 | Aaron
essentially red teaming every single model constantly to try to find the most performant and cost effective models for each part of the model cascade. But also you retain the ability to opt in and out of models. So if you guys want to, you know, rely solely on us models that's something that we've done with customers before or even as you said, connect to some of their internal agents for certain parts of the model cascade… this. 

36:31 | Jerry
Is super helpful. Thank you. This is a perfect level of detail. If we were to do say a specialty pharmacy use case has really deep things around really explicitly like specialty drugs which are specialized… foundational models, probably have great awareness of a lot of them. But a lot of things happen in this space. Are we able to choose? Like if Sutter developed our own model, would we be able to pull it in? 

37:00 | Aaron
Indeed, we can do that through our tool calls. It's kind of like my first… way that I would go. But we also are working on kind of agent to agent procedures with some of our different customers. And so that's another potential way that we could draw that information in. We also are working on… some of these issues… particularly on like pharmacy pronunciation and like pronunciation of different drugs with different customers. And that's more where we're using a combination of fine tune models as well as configurations… on the text to speech side in order to get like an accurate behavior and. 

37:52 | Laura
Jerry, I think this goes into like depth of questions about epic depth of questions about different things like if we needed to look at your formulary and kind of cross reference both pronunciations, but also like what's in hand and on stock kind of in Sutter facilities. Like we can talk through all of those details. But I think like assume base level we're investing in medication recognition and then want to make sure that this works for your facilities. 

38:16 | Jerry
Great. Thank you for that. And I just forgot to ask you're fully multilingual correct? Fully? 

38:22 | Aaron
Multilingual allow for language switching within a conversation or language detection, working with global banks, all different kinds of customers in different languages. The other thing that I will call out that I believe is a real differentiator of decagon and particularly important in the health care and more regulated industries is a… couple of these models here. So detect malice, degraded output check. And behind the scenes, there's another one that's running, which we call action hallucination detection. We have built a series of supervisor models that run at each turn in the conversation and essentially gate the agent's response with a few checks before it actually gets pronounced back to the user. So it's almost like if Mike could know what I was going to say in this conversation and cut me off if he thought I was going to say something stupid and regenerate my response. And so what this allows us to do is have, really strong guardrails against conversations or topics that you don't want to happen. Not only are we testing that in simulations, evaluating it after the conversation? But we're one of the only vendors that does this in real time checking for things like prompt injections. The agent may be giving medically sensitive advice, all of that's happening each turn in the conversation. So you can really be confident that when you put a rule into decagon about something that the agent should or should, not, do you're getting a final check in real time? 

40:09 | Jerry
That's great to hear are your, if you will guardrail agents? Are they optimize for health delivery already? And then we train and fine tune for not train but fine tune from there exactly? 

40:24 | Aaron
Yeah. So we come to the table with a series of pre built guardrails guidelines and supervisor model configurations that we've built with some of our flagship healthcare partners. And in the case of like some of these outbound use cases, we're working with a couple of large payers and providers to help develop really best in class guard guardrails great… them. So, I think that covers a lot about how we're doing model selection and development. The other thing that I'll call out is that we have an internal team called decagon labs that is dedicated fully to researching this. And since I've gone to the company, our latency has gone from is essentially gone down by a half companies. We're now using 80 percent models that we've built or fine tuned in house. And so we're really progressing towards a future where decagon is optimizing each step of the model pipeline process consistently based on your guys' needs. 

41:43 | Aaron
Jerry, could you remind me what was the next topic that you wanted to? 

41:47 | Jerry
Get into? But the good news is we have this on so we could gemini, I had to do it. Not because I was trying to be a jerk. It's because I'd forget too fast. Can we get gemini to pull up what I said? I don't remember it's only because you did the demo and it made me think of a litany of things. Anyway. I've been wondering about agent to agent in case you get into a really complicated. So why did I think that you went from the scheduling intention to the mychart intention? Those are very different agents like just so framework wise. How'd that be done? Wanted to talk about your agent? That kind of looks at everything like your ongoing supervisory evaluation, self healing agent, if you will, self improvement agents that'd be useful too. And also? 

42:27 | Aaron
We're also talking about tools. Yeah. So let's touch on both of those things. Oh, tools. 

42:31 | Jerry
Yeah, apis and tools. Yeah, great. 

42:34 | Aaron
So let's start by talking a little bit about testing and evaluations and agent analysis. A lot of it happens through duet or I like to drive a lot of these changes through duet because duet is not just like a simple chat bot. It's actually able to update and edit every single screen within decagon and it's running on its own agent operating procedures. Duet is actually built on decagon. And so, for example, when I ask it, hey, I want to build a new agent operating procedure or, hey, can you create a simulation to test this specific scenario? It has all of our best practices about how to do that. And then it'll go ahead and actually build these things in the UI so that you don't have to do any clicking. You're just speaking in plain English. So you can see here, I asked it to analyze the last month of conversations and identify opportunities for improving my agent operating procedure coverage or the knowledge base itself in order to improve deflection and customer satisfaction. And so it went kicked off an analysis launched four parallel investigations and you can see it's written up opportunities to impact conversations. So, for example, we found that most of our one star conversations like where people were pretty upset are because people were asking things like do you accept blue shield ppo? But the agent doesn't have any relevant information. All it says is we accept most major medical plans with no payer specific detail. And so, it's proposed a series of fixes like we should create an insurance verification aop, in order to essentially resolve more of these conversations. Cool. From here, you can see that the agent then can actually go ahead and build the agent operating procedure itself. And so what this allows you to do is go very quickly from a… suggested… change that might drive up deflection, to then an actual operating procedure that the agent can run with. Similarly, we can do the same thing with simulation. So if then I wanted to test those simulations, I'm going to say something like, so you'll see here, I actually created an aop for forget password based on like the call that we went through earlier. If you'll remember that the agent didn't have a lot of information about how to reset my password. So I had to come up with an agent operating procedure to actually just reset my password over the phone. If I have my email address in the last four digits of my social security number. And so you can see from like a very quick conversation, it's built a robust agent operating procedure using our best practices. And now I can ask for something like simulate five conversations. To show me that the operating procedure works as expected and what will happen now is the agent will come up with a simulation. So you can see here, an example of a simulation allows us to define particular checkpoints, like the user wants to confirm their identity. You can add a scripted response if you want to see like how the agent behaves in this context of a very particular message. Like if I were to say my heart hurts, what would happen in this case? And then you can see that we actually get a real conversation generated. And one thing that's pretty cool, I think is that it's a full voice conversation. So you can actually hear it'll be a voice talking to another. It'll be an agent talking to another agent back and forth. And this allows us to see where certain checkpoints and responses, correct? Where we actually going through the agent operating procedure as expected. And it allows you to evaluate essentially any criteria or assertion that you want to judge the agent's behavior on. 

47:17 | Jerry
This is a super powerful harness. I like it. I have a lot of questions. So I'll try to be good and not rapid fire at this thing. So super powerful, you can do the simulation. So it's given that it's a bot to bot test. So patient bot and I can see you can write the eval, can you prompt it to tell the patient bot the test like, you know, being precise or you could even verbatim, right? Just like you did as a human. But on top of that because it is going through the speech to the text and text to speech and stuff. Can you make it simulate noise and mispronunciations and accents and things like that? All those things that really trip up bots or is it mostly testing the ability to take more or less good texts and get it through the llms properly? You? 

48:12 | Aaron
Can test basically like mispronunciations? 

48:20 | Aaron
As in, if you pass it garbled text and see how it responds, this ultimately does just generate the text based on the agent operating procedure and then uses the text to speech model, which typically the text to speech model is going to itself avoid mispronunciations… or garbled text. I find it more useful for judging the agent's workflow following ability. A lot of the other things you talked about are actually kind of built into the core agent like interruption handling, margins, accent detection, etc. 

49:06 | Jerry
Okay. That's super helpful. I'll go. 

49:09 | Mike
Ahead. Jerry, you keep going. 

49:12 | Jerry
And then we don't have to spend that much more time on this because there's other areas of scope you might want to show me, but this is super powerful. One question is as you build these, can you actually then great love it. Make this part of my ongoing regression in? Okay, perfect. That's exactly what we're doing. 

49:32 | Aaron
Is creating like a, we have a golden set of simulations that must be passed before you move anything from staging into production or from one of your workspaces into production? And that's part of our versioning suite is like gating a new agent version to performance. Yeah. 

49:50 | Jerry
Perfect. And then. 

49:52 | Mike
Jerry, just one thought that came to mind while Aaron is navigating here. And I'm sure you're already thinking this, you know, you can make, the agent experience as flexible as you want or as, you know, controlled as you want. But, you know, I could get that outbound phone call about scheduling my appointment, and then I could ask it to help me reset my password, and the decagon agent will easily flex between all of the different aops that you want to be available. In that experience. It does not have to be rigid but it could be as rigid as you want it to be. I see. 

50:27 | Jerry
So what I'm hearing maybe is a construct that's different than what I was thinking which is I was thinking passing between agents you're set up to just pass one agent that passes different aops between them. 

50:38 | Aaron
Exactly. Yeah, we got it. Okay. That's helpful. A couple things to touch on. I know we've got eight minutes. I'll try to go rapid fire first. Is we have an actual like campaign management tool within decagon as well. So you can do things like select my healthcare follow up outreach, attempt it one time via voice, then maybe attempt to send another, you know, SMS text to remind the person after 24 hours. All of this allows you to reach out to lists of people, attempt delivery and actually track whether people are responding. It also allows you to do things like maybe you're doing a health risk assessment and the person doesn't finish the hra in their first go, they finish half of it. You can then call them back or send them a text and say, hey, we still need like five pieces of information from you. Can you give us a call back when you'd like… need to? 

51:39 | Jerry
Do this where's that information stored in a case like that? Do you hold it locally until it's finished? And then we do like an API or that's just kind of, you have to design it. It's. 

51:49 | Aaron
designed through these tools. So ultimately, you would probably have a tool that pulls the conversation for a particular user and stores that data, you know, pushes that data to one of your guys' systems where you're keeping track of like the hra results. And then what the agent is keeping track of is I am still missing these four pieces of information. Therefore I need to follow up, got. 

52:15 | Jerry
It, so the source system state the source system of the data, you're keeping the source of the conversation? Okay? Perfect. Exactly. 

52:23 | Aaron
All of the relevant and all of like PII or things that you want to redact from those conversations can be configured as well. We by like default only store the conversation transcripts and we have a zero day retention policy with all of our model providers. 

52:47 | Aaron
I know you said you wanted just screens go for it, Jerry. Just. 

52:52 | Jerry
A quick question. If. 

52:58 | Jerry
need to do this, how much of a workflow engine are you on top of this? And so what I mean by that is if it's like do some pre processing, get some data, sort out logic, call, these people don't call these people, then call, I get, you can call tools and write things into epic like a patient record. But then after that, maybe do something else. Where do you fit in orchestrating a broader workflow? And what do you see? Do you typically see, you know, triggers would do it? And it's just like epic sftp file and it fires or an events fire it or maybe just stop talking and see what you think. 

53:34 | Aaron
It's highly configurable. We have this concept called an automation which allows you to run tools, python tools either before the conversation after the conversation, or batches of conversations which can help you do things like what you're talking about, where you like process the latest data from. 

53:55 | Jerry
Epic and. 

53:56 | Aaron
that helps you filter into a list of folks that you need a call or, you know, updates a bunch of records on our side. The other way to do it, is kind of in a more custom way through these through just tools alone. And you can see our tools here. They are essentially python code, that runs within the decagon environment. They also can be managed by your team within your guides as GitHub. And then pushed directly into decagon. Another powerful thing that they have is this concept of a, what we call a conversation variable. What conversation variables allow you to do is read through the conversation to date or to the point that you're at in the conversation and extract information that the user has said, which then gets pulled into the context of the tool. And so this is really powerful for things like transcribing numbers or urls which I think we were talking about or names. So we can do something like a conversation variable called phone number and we might say… find the most recent occurrence of… the user saying their phone number. And then regardless of like the format or the like exactly how our engine transcribed the person's phone number, it can then be passed into this tool so that you can format it properly to then get passed back source systems in, the format that you wanted it to be recorded in. 

55:49 | Jerry
Super real quick. 

55:50 | Mike
Team. Just a time check. I know we got three minutes here. Thank you, Aaron. You know, one other thought Jerry that comes to mind from a use case perspective, you know, you heard the voice. Any, any communication we're having could always end with and don't forget to download my chart where you have free access to all of your, you could be over text, you know, with a link to downloading the app, when you call a cache app with their decagon voice agent, I've said things like, you know, I've never used cache app. How do I get it? And they're like simple, go download the app from your iOS store and I'll wait here and walk you through the process. So just like a lot of different things, we could maybe help you with here even beyond care recommend or, yeah, practice. 

56:38 | Jerry
Super helpful is your, a, is your SMS is a conversational AI? So basically the same exact car, you could do the voice harness. You could flip on a text. And if the same thing happens. 

56:50 | Aaron
Everything is the same. The entire engine runs across any different channel that we want. 

56:55 | Jerry
That,, was that all channels thing, right? That's great. Okay, perfect. Awesome. 

56:58 | Mike
So with two minutes left Jerry, how did we do against your desired outcomes? 

57:04 | Jerry
It's great. It's perfect. Aaron. Well done. Thanks. Sorry for, the brain dump of all the questions but, you nailed them all super powerful. 

57:14 | Aaron
Fun doing. 

57:14 | Mike
It super. 

57:16 | Jerry
Powerful platform. I appreciated what I saw having worked on not as good of a platform just because it was older. So a lot of the stuff you've automated, I was building by hand and like evals and red teaming and all those harnesses, I was literally building those llms as my own personal ones internally to do that to automate work. So this, I very much appreciate all that. Cool. So next steps for you. So this is really I need to continue… this, you know, looking at what you all did was super helpful. I, it's ahead of where I am internally in terms of, I need to do some internal assessments of our current situations. I, you know, I know of some use cases. I need to gather up more specific ones and do some. Basically, I just need to tell an internal story, right? Of what we're doing, how we're doing it. 

58:14 | Jerry
Jerry one I, one idea. 

58:15 | Laura
For that, we've started to think through like how we would frame business case based on how we're trending in other conversations and weaving that narrative together. You know, if you need to time to sync on those internal conversations next week, we can give you that week and then maybe we can sit down in person when I'm in San Francisco and we can talk through, you know, how we're seeing that business case strategy align. 

58:38 | Aaron
I have. 

58:38 | Laura
a slide with dollar figures which tends to be more either revenue generation or cost cutting, but we can actually kind of go through the map of these games beneath this and all of the assumptions I think. 

58:47 | Jerry
That'd be super valuable. I'll tell you that, that's super value. And the thing I really am trying to, the story, I really need to figure out this is vendor agnostic. Third part outside of epic, it's vendor agnostic is… well, I can just be completely transparent on what problem I'm trying to solve for is, you know, your tool is going to be, your product solution is going to be light years ahead of where epic is. You're an epic first shop. So the storyline is, yes, there's business value to do something sooner with something more superior. Can you wait or do you not wait for epic? That's the first question because people are going to say, well, by the time you go through procurement and you do this and that and whatever, and you do the integrations and we expose our apis and even though they could do something in five weeks, we're going to take four months to expose a patient API, right? They're going to go through and say, well, then we could have done that in epic maybe with a lesser capability in epic, but we could have done it for the same amount of time. And now we don't have integration maintenance. That is the ongoing conversation. So, yes, I can flash, we can flash up the numbers. Those are going to be helpful. But being able to tell that story to say, this is why you don't wait for epic to catch up. That is the number one thing that requires me to find use cases that are so urgent and then tell this value story that you just said Laura, and go look. This requires this level of caliber and this level of good. We're dealing with a senior population. You can't have the B version of the C version of voice, right? Or whatever. You know, what? That's the story I need to come up with and it needs to be rooted in some very specific. But that was helpful because what I did say is like, where would you start? So you're seeing very specific use cases where you could say this system used us because, you know, epic's just not going to be there any day soon or the value is so big or, you know, the speed of the market, whatever the Ging is that's the ones that will help me is being able to tell those tales. And, you know, everyone in healthcare, they follow each other like here's, why they didn't do it. Not the cerner ones. They've got to be epic stories. Cerner will not fly of. 

1:01:00 | Laura
course, of course, happy to help curate that one piece of data. Maybe two pieces of insight. I'm probably going to go be in Madison during ugm and meet with Carissa and some of the AI team specifically and kind of have deeper chats on this and kind of understand where they're at my knowledge, is all what we're able to access as vendors with what's new in hello world and some of those different capabilities. If there's anything that you're looking at specifically from their galaxy notes or user web, please let me know. And I'm happy to kind of probe more specifically in those conversations but we're parallel passing a lot of our strategy work and working with them, do? 

1:01:38 | Jerry
You all have access to user web and galaxy and stuff or not? 

1:01:41 | Laura
No vendors do not. Yeah. I, 

1:01:43 | Jerry
know, I didn't have it either. Yeah, because obviously what we do is I literally go in the galaxy and I just type in conversational AI, right? And it gives me pages of coming in dev idea, right? I get all those pages. So I think your biggest thing is you're going to do this obviously as part of, your strategies, you're going to go to ugm, you're going to go look at AI factory and everything. If I see where they're going and you're going to have to tell what I'm asking you is the story you're going to figure out anyway as a company, which is how do we differentiate ourselves and play the roadmap game? Where do we play? Where don't we play relative to where epic's going. Now? What do we don't know? Is epic going to lean in with all their voice stuff and say, yeah, we have all that, but it's really mostly for ambulatory because we optimize it for that. But it's I don't know where they're going to go, right? Or maybe they pre built all their use cases around discharge and transitions of care, but they ignored access, doubtful, right? They're going to do access anyway. So the thing I'm thinking is exactly the things you're going to be thinking and already are from a strategy perspective. So that's why it's not too hard to explain what I'm doing. 

1:02:47 | Mike
With this and with all of this in mind, okay. So, so just looking at the calendar real quick on dates that Laura is in town weddings you said third, Wednesday and Thursday or Thursday and Friday, Jerry are. 

1:03:01 | Jerry
usually, Wednesday, we're Wednesday, Thursday in the office because Laura's gonna want to see Syrian. Yeah. 

1:03:06 | Mike
Wednesday, Thursday? Okay. Can you just share, and that is what's the date on that? Laura? Is that like the fourth fifth or fifth? 

1:03:13 | Laura
It'll be the fifth and sixth fifth and. 

1:03:16 | Mike
six, how does that look for you? Jerry? If you can take a look real quick? 

1:03:22 | Laura
My fifth is entirely clear and everything that I have on the sixth, it looks like I can rearrange it's all internal. 

1:03:33 | Jerry
Are we trying to find a actual time slot right now? Mike? Yeah. 

1:03:37 | Mike
Just like let's get it on the calendar if we have to hold your? 

1:03:40 | Laura
Test for this? 

1:03:42 | Jerry
One second. Oh, shoot, I wonder if Sherian's on vacation? Oh… oh, well, that. 

1:03:52 | Laura
Would be a shame. But that is the week that I'm in San Francisco. So happy to meet you and any others on your team that you think would be kind of valuable counterparts? 

1:04:01 | Jerry
One sec. 

1:04:12 | Jerry
Oh, you know what? Why don't we just tentatively say like three to four on Thursday, the six? 

1:04:20 | Mike
Great. 

1:04:23 | Jerry
Laura. 

1:04:24 | Mike
I'll leave if you don't if you don't mind, can I leave calendaring to you? Just since I will be, I'll be out of town and this will be an onsite for the two of you. 

1:04:34 | Jerry
Yes. 

1:04:35 | Laura
Jerry sending that hold for your calendar right now? Oh, nope, I did my time zone math wrong? 

1:04:43 | Jerry
I'll just send it to you. I already put it in my calendar. Oh, thanks. And however. 

1:04:49 | Mike
You all want to do it if Laura's coming on site to you if you want to come to our headquarters, if you all are going for a walk, whatever you all prefer. 

1:04:59 | Jerry
Where are you all located? We're. 

1:05:01 | Mike
next to the Salesforce tower. Yeah. 

1:05:04 | Jerry
I'll just put it in and we can decide that as we get closer, great. I know he'd like to see you. Oh, that's great. Sorry, DEC a G o N decagon that's it. 

1:05:16 | Mike
Yeah. And then just as we thought about and I'll leave you in a sec as we thought about our desired outcome of this meeting, which was to get your sponsorship, you know, getting some people from, you know, some additional folks familiar with decagon. It sounds like you saw enough to think about that as where we go down the path together. But I don't want to put words in your mouth there, Jerry. What do you think? 

1:05:41 | Jerry
The information, the content, the context was exactly what I wanted to see and needed to see. It was great. So, thank you for that. From the sponsor's standpoint, you have my sponsorship in the sense of third party moderate advanced solution. Yes, from a specific brass tacks, I don't know what our strategy is. And so every right I have to still look at Sierra. They're already in house. Even if people said we agree with you, let's go third party modern. They're going to say, well, why not Sierra? So I need to do more homework there. I need to actually go look at Sierra. I don't feel super compelled to look at hyrule. I don't think I'm going to, I need to know enough to be able to say, why not? Why am I not in hyrule and I'm just going to be because I say, I suspect it's a modern tech. Yeah… this. 

1:06:33 | Mike
Is what you're going to see the minute you start asking for more complex use cases, whether it's because folks are on the older side or not. The minute you start asking for more complex use cases is the minute they will have to go to the black box and code agents and code changes. 

1:06:56 | Jerry
Maybe just to be sure Sierra's pretty modern too. I mean, they're oh, 

1:07:00 | Mike
no, no, for sure. They are, look, the products are very similar in terms of, you know, what an outcome is going to be, what you're going to see from a difference perspective is, how long the build process takes, how long the iteration process takes? Because of the work that has to get done in a different way than what? 

1:07:20 | Jerry
We just showed agreed. So the first question is epic or not epic and all those reasons that's the biggest hurdle to get over. And then if it's like, okay, not epic, then the next one is what, and to your point, then that's classic eval against those things. And just like you said, that's why this was super helpful. I see how modern this is. I've built in really not as modern solutions. So I as a builder see the value and the speed and the ease when Aaron went through it. I was like yep good. Awesome. 

1:07:50 | Mike
Then in that case, what will be compelling, I think for you in the future as soon as you're ready for it, is when we do let you get hands on keyboard with the product, which will happen much faster than the days of buying software in the past. So as soon as we get sponsorship to start this process, we're more than happy to get you in the product. And then the last thing I know you're on, I know you lead the product tank, SF, world, super exciting stuff there. If there's ever a need to get speakers, I'm happy to champion getting either Ashwin our co founder, Jesse, our CEO, or bihan our head of product to participate there that. 

1:08:35 | Jerry
Would be super cool. I appreciate that. Yeah, we can. 

1:08:40 | Mike
Sync on that later, but thank you for the time, Jerry, I'll get some follow up. So we'll get that stuff out to you and then we'll get you and Laura talking in a couple of weeks. And if there's anything that comes up in between that we'd love to re, engage and help get anybody else educated on what decagon can do. 

1:08:56 | Jerry
Awesome. Thank you so much. This was really helpful. 

1:08:58 | Mike
Thanks, Jerry. Take care. 

1:09:00 | Jerry
Bye. 

---

## 🔗 Related in this vault

The most concept-dense artifact in the vault — a real healthcare demo touching nearly every idea. Full map at [[Home]].

**Platform mechanics demonstrated:** [[AOP]] (plain-English outbound procedure) · [[Multi-Model Cascade]] (intent SLM + GPT/GLM, Qwen fine-tunes) · [[Supervisor Models]] (malice / hallucination detection per turn) · [[Guardrails and Guidelines]] (pre-built healthcare guardrails) · [[Duet]] · [[Simulations and Evals]] (bot-to-bot, golden set, regression) · [[Tools and Integrations]] (conversation variables, automations) · [[Glass Box]] (forensic trace) · [[Omnichannel and User Memory]] (all-channels, configurable memory)

**Voice tech Jerry probed:** [[Voice-to-Voice Latency]] · [[Cascaded vs Speech-to-Speech]] (his "TTS or speech-to-speech?" question)

**Strategy & the deal:** [[AI Layer vs Rip-and-Replace]] (the core thesis Mike sold) · [[Point Solution vs Platform]] (Epic-first, vendor proliferation) · [[Natural Language vs Black-Box Building]] (the anti-Sierra wedge) · [[Competitive Landscape]] (Epic / Sierra / Hiro) · [[Deflection]] · [[Escalation]] · [[Hands-On Product Access]] (Mike's closing promise: *"when we do let you get hands on keyboard with the product, which will happen much faster than the days of buying software in the past"*)

**Cross-reference:** [[Fortune 500 Sierra Implementation Observations]] (the competitor Jerry still must evaluate) · [[cx-infrastructure-guide]] · [[SimplePay Demo Script]] (the polished cooking-show version of this demo motion) · [[Demo Prep Skeleton]] (demo-prep skeleton)

## My take
<!-- What was Jerry's real objection? What would you follow up with to beat "why not wait for Epic?" -->
