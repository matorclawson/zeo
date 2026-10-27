[Logos appear one by one as Rod names them]

smolagents, LangChain, LlamaIndex, LangGraph, OpenAI's Agents SDK, Rasa. There are dozens of AI agent frameworks now, and every one of them says it's the best way to build your agent. So which one should you actually use?

[On screen: the three ratings appear one by one as Rod names them]

In this video, I'll walk you through eight of the most popular ones and rate each on three things. One: how easy it is to get started. Two: how much control you have over what it does, like making sure it always checks a customer's identity before it moves their money. And three: whether it holds up in a real production environment.

I'm Rod Rivera. I spent fifteen years building AI systems at companies like Alibaba Cloud, Huawei and Samsung, and today I teach AI as a professor. By the end of this video, you'll know which AI agent framework best fits the agent you're building. We'll start with the simplest one and work our way up.

[smolagents logo. Tag: "The simplest". On screen: 29.9k GitHub stars]

smolagents is the simplest framework on this list. You give it a task and a few actions it's allowed to take, and the AI works out every step to take on its own. It even writes its plan as small pieces of code and runs them.

It comes from Hugging Face, the company behind the biggest library of open AI models, and it has about thirty thousand stars on GitHub. The fun part is how small it is. The core of the agent is just a couple of thousand lines of code, so a developer can read through it in an evening.

That makes it the quickest way to see an agent working, and a great way for a team to learn how agents behave. The flip side is that obviously, the AI decides everything, so it can take a different route every time you run it. And its updates have slowed down this year.

[Scorecard: smolagents. Easy to start 5, Control 1, Ready for production 1]

So how does smolagents score? For getting started, it gets the full five stars. A task and a few actions are all you need, and nothing gets you going faster. For control, just one star. Remember, the AI decides every step, so the order is completely up to it. And for production, one star as well. An agent that can take a different route every time, with updates slowing down, is a risky thing to put in front of customers. It's at its best for prototypes and experiments.

Letting the AI run everything is fine for a prototype. But the moment your agent does real work, you'll want a lot more built in around the AI. And that's what these next two are all about.

[Title card: The AI labs' own kits]

[OpenAI Agents SDK logo and Claude Agent SDK logo side by side. On screen: 30.1k and 8.3k GitHub stars]

Next up: the OpenAI Agents SDK and the Claude Agent SDK. Both come from the companies that build the models themselves, so they're designed to get the most out of those models. The AI still decides the steps, and the kit gives it everything it needs around that. Where they differ is in what they're built to do, so let's take them one at a time.

[OpenAI Agents SDK logo. Tag: "The lightweight team-builder"]

OpenAI's Agents SDK is the lightweight one, and it's built around one idea: a small team of specialist agents that pass work to each other. That passing is called a handoff, and it works a bit like a receptionist putting you through to another department. To keep the team in line, there are guardrails. These are checks that run alongside the AI and stop it the moment something looks wrong, like a message that looks like fraud. It can also pause for a person's approval, and it records every step your agent takes, so you can see exactly what happened. Still, it stays lightweight on purpose. So let's move on to Anthropic, where it gets more interesting.

[Claude Agent SDK logo. Tag: "The heavy-duty worker"]

Anthropic's Agent SDK is the heavy-duty one. It's built for a single agent that does long, hard jobs on a computer. It's the same engine that runs Claude Code, Anthropic's coding assistant, so a lot of handy features come built in. Give it a job, and it can open and write files, search the web, run programs and hand pieces of a big task to helper agents. Until last year it was even called the Claude Code SDK. Anthropic renamed it because people were building far more than coding agents with it.

That makes it brilliant for long back-office work, like going through a folder of five hundred contracts and flagging every unusual clause, with a person checking the results afterwards. It runs on Anthropic's Claude models, so you'll be using Claude for everything.

[Scorecards: OpenAI Agents SDK. Easy to start 4, Control 3, Ready for production 3. Claude Agent SDK. Easy to start 4, Control 3, Ready for production 3]

So how do the two labs' kits score? For getting started, both get four stars. They're quick to set up and well documented, but there's more to learn than with smolagents. For control, both get three stars, a big step up from smolagents' one. OpenAI's kit earns that with its guardrails and approvals. Claude's earns it because you can decide, action by action, whether the agent is allowed to do something, blocked from it, or has to ask a person first. But in both kits the AI still plans the steps all on its own - which means it could very well get that plan wrong, and things could go awry. And for production, it's three stars each. Both companies pitch their kits for real production agents, but because the AI does the planning, they work best where somebody keeps an eye on the results.

Now, both of those kits come from an AI company, and they're built around that company's own models first. The next framework is the opposite. It doesn't belong to any AI company, and its whole point is connecting any model to any system you have.

[LangChain logo. Tag: "The connector". On screen: 148k GitHub stars]

That's LangChain, the biggest name on this list, and what sets it apart is the sheer number of connections. Think of it as a giant parts bin, with over a thousand ready-made connections to AI models, databases and business tools. Your developers can plug into almost any system you have, and switch to a different model without starting over. That sounds great, but it also means your team has to know which parts to pick. If you don't know exactly what you're doing, things get messy fast.

It has about a hundred and forty-eight thousand stars, more than anything else here. It launched in October 2022, just weeks before ChatGPT, so it was already there when everyone suddenly wanted to build with AI. LangChain changed a lot in its early years, and it settled into a stable version 1.0 last October.

[Scorecard: LangChain. Easy to start 4, Control 3, Ready for production 3]

For LangChain, I'd say four stars for getting started. With all those ready-made connections, you can have something working really quickly, as long as you pick the right parts. Control gets three stars, for the same resaon as the labs' kits. Out of the box, the AI picks its own path, but LangChain lets you add checks around it, like asking a person to approve a step, or hiding personal data before the AI ever sees it. For production, three stars too. On the plus side, a huge number of teams run LangChain live, and since version 1.0 it's finally truly stable. On the other hand, because the AI still plans all on its own, you'll want proper testing and monitoring before you trust it live with customers. Some of the next frameworks we'll cover are much stronger in that regard. 

[LlamaIndex logo. Tag: "The librarian". On screen: 52.5k GitHub stars]

This next one is a totally different animal. LangChain tries to connect your agent to everything. LlamaIndex is best known for one job, and it does it really well: finding the answers buried in your documents.

Think of it as a librarian for your agent. It reads your PDFs, policies and manuals, even scanned pages and tables, cuts them into small pieces and keeps an index of what's where. So when a customer asks about the fee for an international transfer, LlamaIndex finds the exact paragraph on page thirty of your fee policy, and the agent answers from that instead of from memory.

It started a few weeks after LangChain, under the name GPT Index, and today it has about fifty-two thousand stars. Its own website now says it turns any document into AI-ready context. For agents that live in documents, that makes it one of the strongest choices out there. It's also added Workflows, so you can set the steps of a process around those documents yourself. For agents that don't revolve around documents, though, it's less of a natural fit.

[Scorecard: LlamaIndex. Easy to start 3, Control 3, Ready for production 3]

I'll give LlamaIndex three stars for getting started. Reading a few PDFs is quick, but getting it to find the right paragraph across thousands of messy documents takes real tuning. I'd also give it three stars for control, because Workflows let you set the steps around your documents, while the AI still decides how to answer - which again, is not inherently bad, but I'll explain later why it's not always good either. And three for production. The document-handling side is mature and widely adopted, but the quality of the agent you build around it ultimately depends on your team.

[Title card: Then real customers show up]

[On screen: a bank customer chat. "Move 500 euros to my savings." The agent first asks the customer to confirm who they are]

Now, with every framework so far, the AI decides most of what happens next, and I keep talking about that lack of control. That's fine for a lot of jobs. But picture an agent that talks to customers at a bank, an insurer, a telecom company or a hospital. There, some steps have to happen exactly right, every single time, like checking who the customer is before anyone touches their account. Leave that to the AI's judgment, and one bad call means an angry customer, or even a fine - or literal lives lost.

[Rasa logo. Tag: "Built for control"]

That's exactly what this next framework, called Rasa, is built for: agents that talk to customers, where some steps have to be exactly right. What makes Rasa different is that it splits an agent into two jobs. The AI works out what the customer means, and your business process runs the steps, exactly as you wrote them. So when a customer asks to move money, the AI understands the request, and your rules check the funds, confirm and send, in that order, every time. You get the flexibility of AI, plus business steps that never change, and that's what real production environments need.

[Screen: a transfer process in Rasa Studio, the visual builder]

Your designers and business people can build and review those processes visually in Rasa Studio, while your developers connect your own systems. You can test whole conversations before launch, and see exactly why the agent did what it did, which is exactly what your compliance team will ask for.

Rasa has been building conversational AI since 2016, years before any other framework on this list. Swisscom, for example, took its new AI assistant from prototype to production in twenty weeks with Rasa.

[Scorecard: Rasa. Easy to start 4, Control 5, Ready for production 5]

Rasa is the framework built for real control. For getting started, it gets four stars. There's a free playground called Hello Rasa where you pick a banking template and have a small working agent in minutes. I've linked it in the description. A full rollout takes more setup than that, which is why it's a four and not a five. For control, the full five stars. This is the first framework where your rules decide the important steps, and the AI's only job is understanding the customer. And for production, five stars as well. You can test whole conversations before launch, see why the agent did what it did, and companies like Swisscom run it live with their customers.

Rasa is built for agents that talk to customers. But a lot of AI work happens inside the company, connected to email, documents and internal systems. And at a lot of big companies, those systems run on Microsoft.

[Microsoft Agent Framework logo. Tag: "The one for Microsoft companies". On screen: 14.2k GitHub stars, AutoGen 61.4k]

That's where Microsoft Agent Framework comes in. Its big selling point is that it slots right into a company that already runs on Microsoft. It works with the tools your developers already use, in the languages they already write, and it comes with long-term support from Microsoft itself.

It also has a simple, very useful approval feature. You can mark every action your agent can take with whether it needs a person's approval. So looking up an invoice just runs, and every payment waits until someone says yes. And it has workflows: a fixed process where you set every step yourself, with approvals and the option to pause and pick up later.

It's also the newest one here. It reached version 1.0 this April, which is why it has only about fourteen thousand stars. But it's the successor to two big Microsoft projects, AutoGen and Semantic Kernel, and AutoGen alone has over sixty thousand. Microsoft merged them into one. AutoGen is now archived, and Semantic Kernel mostly gets fixes.

[Scorecard: Microsoft Agent Framework. Easy to start 3, Control 4, Ready for production 4]

I'm giving Microsoft Agent Framework three stars for getting started, because it's a big framework to learn, especially if your team is new to Microsoft's tools. For control, four stars, one more than LangChain, because those approvals and workflows let you lock down the important steps. And for production, a strong four, with Microsoft standing behind it for the long run. The only thing holding it back is that it's brand new, so it's only had a few months out in the wild.

Now, some teams want to design the whole path themselves, every step from first to last. For an internal process, like paying a supplier's invoice, that means check the invoice, get a manager's approval, then pay. That's what our last framework is for.

[LangGraph logo. Tag: "The blank map". On screen: 43.4k GitHub stars]

LangGraph is the one where your developers draw the agent's exact path, step by step, like a map, starting from a blank page. Each box is a step, and each arrow says what comes next. [show studio interactive canvas] The agent can also stop at any box, wait a minute or a week for a person's approval, and then pick up exactly where it left off.

[On screen: a simple process map. Check invoice → manager approves → pay, with a pause before "pay"]

That's real control. The order of the steps is yours, and the AI works inside the boxes. The trade-off is that your developers design every part of it themselves, so it's a developer's tool from start to finish. Plenty of big companies run it live, including with customers. But the conversation side, like a customer interrupting or changing their mind halfway through, is something your developers have to build themselves.

LangGraph comes from the same company as LangChain, and it has about forty-three thousand stars. And here's a fun detail: LangChain's own agents run on LangGraph under the hood, so if you started on LangChain, LangGraph might feel like a pretty  natural next step.

[Scorecard: LangGraph. Easy to start 2, Control 4, Ready for production 4]

So for LangGraph, getting started only gets two stars, the lowest on this list, because you start from a blank map and your developers design everything up front. In return, you get four stars for control, since every box and arrow is yours. It stops short of five because, for customer conversations, your team still builds things like interruptions and corrections by hand, which means there's a lot less flexibility in there. And for production, four stars. Plenty of big companies run it live, with LangSmith on top for testing and monitoring. It's great for internal processes you want to design yourself, like back-office workflows and long-running research.

[Title card: The scorecard]

[On screen: all eight scorecards side by side, each with its tag]

Okay - so that's all frameworks lined up. If I missed any you would have liked to see, please leave them in the comments below.
To pick the agent framework that works for your project, think about what a mistake would cost you. For a prototype, smolagents gets you there fastest. For a small team of agents passing work along, go with OpenAI's kit. For a long, heavy job a person checks afterwards, Claude's. If you need to connect lots of systems, LangChain. If the answers live in your documents, LlamaIndex. If your company runs on Microsoft, Microsoft's framework. If it's an internal process you want to design from scratch, LangGraph. And if customers talk to your agent and some steps have to be exactly right, Rasa.

If that's you, you can try Rasa for free with the Developer Edition and a ready-made banking agent to start from. Both links are in the description.
