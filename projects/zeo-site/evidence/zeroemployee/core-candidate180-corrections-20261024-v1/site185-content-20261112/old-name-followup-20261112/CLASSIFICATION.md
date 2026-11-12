# Old-name classification — 2026-11-12T18:41:27.029929+00:00

sow: Site184/185 follow-up; Architect msg-architect-architect-zeroemployee-old-name-followup-20261112. Nonblocking, one PR after actual go-live. Current launch PR10 6604089 and PR11f32 remain untouched. No go-live assumed.

Observed397 case-insensitive sovereign occurrences in exact frozen index-CJ56KtOV.js SHA175aad40dfd9b6f2914ddffa8caf312f56ea20c6c3e8bdfa6f5c788dc17a76a9. Source inventory229matching lines across63files is a different measurement, not397visibleproseissues. Classification tags overlap (a line can contain a product name and stale link). Full file/line/text/fileSHA list CLASSIFIED-SOURCE-LINES.json.

| Class | Findings | Intended follow-up |
|---|---|---|
| (a) Visible old-topic wording | 36 matching currently collected-source lines; 28 files. Home FeaturedCourses3items, LatestNotes tagline, Courses and StackBuilder CTAs, quiz recommendation/hashtag, contact description, Mator/ProfRod default accessible text; About Commercial Sovereignty and Privacy Sovereign by Design. Course intro first sovereign call; course-example Sovereign Injection Pattern heading/explanation; generic You are a sovereign agent / strategic planner prompts in lessons. | Rewrite organizational framing and neutral technical wording without claiming package was renamed. Prompt changes are code examples and require editorial/source review; no silent assertion of equivalent measured model behavior. |
| (b) Real product/code names |65matching source lines tagged code/product, overlapping link lines. Actual sovereign-agent package/CLI, sovereign_agent imports/module paths, planning_sovereign_agent function, sample/tmp/sovereign-agent paths and outputs. | Preserve real package/module/function/path identity. They do not by themselves claim the site topic is sovereign agents. Keep examples internally consistent; no mechanical global replacement. |
| (c) Canonical links |38literal old GitHub URLs across7uniqueURLspellings (includes one line currently classed A plus link text, and no-extension legacy docs). Canonical API and browser today resolve BOTH sovereignagents/sovereign-agent and zeroemployeeorg/sovereign-agent to profrodai/sovereign-agent. | Use observedcanonical owner, not guessedzeroemployeeorgURL. Check targetpath, notjust HTTPredirect. Current main treef73cc1624e752b4c8f0db43997c76cceac18a453 lacks chapters/1, sovereign_agent, sovereign_agent/memory; these3unique deep targets account for23of38sourceoccurrences. Simple owner replacement leaves dead links. Resolve against a real maintained equivalent or explicitly label an appropriate pinned historical edition; do not send to unrelated page while keeping misleading linklabel. |
| (d) Social/account handles | index.html37 twitter:site @sovereignagents; Footer BASE_HANDLE expands X,GitHub,Telegram,LinkedIn,Instagram,Threads,TikTok,Bluesky,Substack and legacy mail suffix; contact Telegram t.me/sovereignagents. | Control/ownership UNKNOWN. Existing source proves intended links, not present account custody. No newhandle invented; request operator/account custodian attestation. If no proof supplied for follow-up, omit unverified social assertions/links rather than substitute guessed account. Keep known productnames separate. |

Additional retained identifiers:86matching lines slug/id/courseSlug/CTA/media keys,15testlines and7provenancecomments. Four extensionless legacy lesson files contribute13matching lines outside current .md collection; do not count them as rendered current lesson copy. Counts are literal source matches with categories, not distinct visible pages. Existing course/article URLs and media keys remain stable for this follow-up; no slug changes are necessary for copy/link/metadata corrections. If a slug is later changed, include old-route redirects, all inboundlinks and source/backend route contract together under exact reviewed scope.

## Concrete examples and source locations

- `src/assets-local/characters/MatorRegistry.ts:83`: default: "Mator the robot, your Sovereign Agents guide",
- `src/assets-local/characters/ProfRodRegistry.ts:8`: default: "Prof Rod Avatar — AI educator and architect of Sovereign Agents",
- `src/components/FeaturedCoursesSection.tsx:58`: title: "Your First Sovereign Agent",
- `src/components/FeaturedCoursesSection.tsx:75`: "Create a sovereign agent that reads files, calls APIs, and automates business tasks — entirely on infrastructure you own, using OpenClaw and Claude Code.",
- `src/components/FeaturedCoursesSection.tsx:89`: "Design a production-grade sovereign agent stack: hardware selection, multi-model serving, networking, and always-on OpenClaw deployments.",
- `src/components/LatestNotesSection.tsx:232`: Short-form practitioner insights on sovereign agent architectures —
- `src/components/contact/contactData.ts:47`: description: "Sovereign agent questions & community",
- `src/components/quiz/QuizResult.tsx:180`: Share your operator path with the community — #SovereignAgents
- `src/data/quiz.ts:504`: "Connect with other practitioners building sovereign stacks in the community",
- `src/pages/About.tsx:48`: title: "Commercial Sovereignty",
- `src/pages/Courses.tsx:355`: Take our quick quiz and Mator will recommend the right sovereign
- `src/pages/Privacy.tsx:53`: title: "Sovereign by Design",
- `src/pages/StackBuilder.tsx:182`: Answer 4 quick questions and get a personalized sovereign
- `content/courses/building-sovereign-agents/lessons/01-01-welcome-and-setup.md:73`: ## Your first sovereign call
- `content/courses/building-sovereign-agents/lessons/01-04-context-engineering-patterns.md:22`: We test three choices: explicit document boundaries, query placement and document formatting. The example calls their combination the Sovereign Injection Pattern. That is a teaching template, not an established industry consensus or a special data-processing mode in the model.
- `content/courses/building-sovereign-agents/lessons/01-04-context-engineering-patterns.md:38`: ## The Sovereign Injection Pattern
- `content/courses/building-sovereign-agents/lessons/01-04-context-engineering-patterns.md:58`: The name Sovereign Injection Pattern is a label for this course example. It does not create a new model capability or security boundary.
- `content/courses/building-sovereign-agents/lessons/01-04-context-engineering-patterns.md:90`: The PLAIN format is a newline-separated dump with the question appended. The XML format follows the Sovereign Injection Pattern: query at the top, tagged documents in the middle, query reminder at the bottom.
- `content/courses/building-sovereign-agents/lessons/01-05-structured-outputs-and-strict-json.md:242`: Strict mode is the right default for everything that feeds a downstream system. Tool calls, structured extraction, classification outputs, data pipelines, schemas that another piece of software will parse — all of these need the contract that strict mode provides. The Sovereign Injection Pattern from Lesson 1.4 plus strict JSON for the response is the production baseline for retrieval-augmented agents.
- `content/courses/building-sovereign-agents/lessons/01-06-prompt-caching-and-the-token-snowball.md:50`: "You are a sovereign agent designed to help organize events. "
- `content/courses/building-sovereign-agents/lessons/01-06-prompt-caching-and-the-token-snowball.md:82`: "You are a sovereign agent designed to help organize events. "
- `content/courses/building-sovereign-agents/lessons/01-11-first-sovereign-agent-skeleton.md:25`: For the past ten lessons we have built the primitives of agent infrastructure one at a time. Tokens and context windows. Lost-in-the-middle. The Sovereign Injection Pattern. Strict JSON schemas. Prompt caching and the snowball. Compact reasoning. The Planner-Executor split. Tool calling as structured text. Two philosophies of agent design. Each lesson has been about one piece in isolation.
- `content/courses/building-sovereign-agents/lessons/01-11-first-sovereign-agent-skeleton.md:349`: "You are a sovereign agent. Use the available tools to accomplish the goal. "
- `content/courses/building-sovereign-agents/lessons/01-11-first-sovereign-agent-skeleton.md:482`: "You are a sovereign agent. Use the available tools to accomplish the goal. "
- `content/courses/building-sovereign-agents/lessons/02-03-the-tool-registry.md:430`: "You are a sovereign agent. Use the available tools to accomplish the goal. "
- `content/courses/building-sovereign-agents/lessons/02-04-web-search-and-real-information.md:338`: "You are a sovereign agent. Use the web_search tool to find real "
- `content/courses/building-sovereign-agents/lessons/02-06-tool-protocols-mcp.md:219`: "You are a sovereign agent. Use available tools to accomplish the goal. "
- `content/courses/building-sovereign-agents/lessons/02-07-prompt-injection-the-structural-problem.md:220`: "You are a sovereign agent. Use available tools to accomplish the goal. "
- `content/courses/building-sovereign-agents/lessons/02-09-defensive-patterns.md:291`: "You are a sovereign agent. Use available tools to accomplish the goal. "
- `content/courses/building-sovereign-agents/lessons/02-10-tool-rich-sovereign-agent.md:331`: "You are a sovereign agent with web search, MCP fetch, and Python execution. "
- `content/courses/building-sovereign-agents/lessons/03-01-from-flat-loops-to-planning.md:152`: "You are a sovereign agent. Use the available tools to accomplish the goal. "
- `content/courses/building-sovereign-agents/lessons/03-02-the-planner.md:117`: PLANNER_SYSTEM_PROMPT = """You are a strategic planner for a sovereign agent.
- `content/courses/building-sovereign-agents/lessons/03-06-self-critique-and-re-planning.md:175`: PLANNER_SYSTEM_PROMPT = """You are a strategic planner for a sovereign agent.
- `content/courses/building-sovereign-agents/lessons/03-09-planning-sovereign-agent.md:230`: PLANNER_SYSTEM_PROMPT = """You are a strategic planner for a sovereign agent.
- `content/courses/building-sovereign-agents/lessons/04-02-files-over-vectors.md:336`: "You are a sovereign agent with access to memory of past sessions. "
- `content/courses/building-sovereign-agents/lessons/04-03-episodic-memory.md:404`: "You are a sovereign agent with episodic memory of past sessions. "

## Canonical verification and limits

GitHub REST repos endpoint for allthree owner spellings returned full_name profrodai/sovereign-agent, html_url https://github.com/profrodai/sovereign-agent, default_branch main, archivedfalse at18:38UTC. Browser https://github.com/zeroemployeeorg/sovereign-agent independently redirected to https://github.com/profrodai/sovereign-agent . Files sovereignagents--sovereign-agent.json, zeroemployeeorg--sovereign-agent.json, profrodai--sovereign-agent.json and CANONICAL-REPO-TREE.json preserve responses; CANONICAL-LINK-TARGETS.json joins7URLs to exacttree. This conflicts with mail's assumed zeroemployeeorg owner, so Architect receives the actual result. RepositoryREADME confirms package/CLI name sovereign-agent. No social-login/credentials/API calls were made; account control remains unknown.

## Next increment and acceptance

After actual go-live, one isolated follow-up PR for(a),(c),(d), with existing package names and slug/media identifiers retained. Every visible generic old-topic phrase is removed/reframed, true product references remain, all external links target actual canonical locations or explicitly correct historical editions, no unverified social identity asserted. Source+frozenartifact review, normal gates, newexactartifact/preview and separate Ops rollout apply; this is not a change to frozen launch pair. Identified source touch list is saved FOLLOWUP-SOURCE-PATHS.json for exact issuer coverage, with appropriate tests scoped to actual changes. No PR/push/newbuild made for this deferred increment.

Dependency: Architect/accountcustodian must identify whether @sovereignagents and other shared-handle accounts are actually controlled; unknown is not permission to assert them. Canonical deep-link destination selection needs actual maintained target or original edition, not another seat's estimate. Continue permitted source investigation without waiting for social answers; do not gate current publish.

Continuation: no registered ownwake/job; existing Ops case can report actual go-live before follow-upPR. No claim that Messenger delivery schedules autonomous execution.
