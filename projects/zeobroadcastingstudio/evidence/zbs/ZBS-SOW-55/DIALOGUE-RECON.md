# Dialogue recon: openings, prompter writing, and human-sounding explainers

Research brief for the Agent Concepts series (Rasa × Prof Rod). Audience: AI product engineers.
Prepared 2026-09-30. All sources accessed 2026-09-30 unless noted.

How to read the evidence labels:

- **[Platform]**: YouTube's own Help Center or Official Blog.
- **[Study]**: peer-reviewed or preprint research, with sample sizes.
- **[Vendor data]**: a company's analysis of its customers' data. Correlational, methods not reviewed. Treat as directional.
- **[Practitioner]**: a named person with a verifiable track record, quoted directly.
- **[Observed]**: I pulled YouTube captions with `yt-dlp` and read them myself. Auto-captions have transcription errors, such as "clawed" for "Claude".
- **[Derived]**: my arithmetic or inference from the cited numbers. It is not a finding from any source.
- **[Unsourced]**: common advice I could not tie to data or a named authority.

---

## Rules we can enforce

Each rule has a threshold that a linter or reviewer can check, followed by its basis.

1. **Opening card: at most 40 spoken words (about 15 s at 160 wpm).** The current `01-hook` card has 117 words, which is 38 to 44 s at 160 to 183 wpm. *Basis:* Retention Rabbit's data found that videos with "a clear value proposition in the first 15 seconds see 18% higher retention at the 1-minute mark" [Vendor data, correlational]. YouTube's Creator Playbook post is titled "the first 15 seconds" [Platform, 2011]. Word-to-time conversion uses Guo et al.'s mean of 156 wpm and Brysbaert's 183 wpm oral-reading mean [Study] [Derived].
2. **Match the thumbnail and title within the first 2 sentences.** Say the thumbnail's words, or show its prop, before second 10. For this episode that means "who wrote it?" and the sticky note. *Basis:* YouTube Help says a high Intro score can mean "the content in the first 30 seconds matched the viewer's expectation of the video's thumbnail and title" [Platform]. MrBeast's memo asks: "How can you know how to start your video if you don't even know what expectations the viewers have of you?" [Practitioner]. Galloway: "Think about how your thumbnail connects to your intro" [Practitioner].
3. **No channel intro, self-intro, sponsor, or series branding before the payoff line.** Put branding in the lower third, or say it in one line of 10 words or fewer after the hook. *Basis:* YouTube's Playbook says "Make compelling content first… share your channel branding later" and "let them see you, or your great content, first" [Platform]. 6 of the 7 tech openings I checked (§1.4) start without a greeting or self-intro [Observed]. I found **no dataset** that isolates the effect of a self-introduction [Unsourced as data].
4. **State the payoff once, in one concrete sentence, and don't narrate an agenda.** Ban "In this video we'll cover…" followed by a list. One sentence naming what the viewer will be able to do is fine. *Basis:* YouTube's 2014 advice: "Tell them what they're going to see… Within the first five seconds the viewer knows exactly what this video will be" [Platform]. MrBeast: "Stop telling people what they will be watching and start showing them" [Practitioner]. Galloway: "Don't waste your viewers time in your intro, get into the value asap" and "The best intro doesn't feel like an intro" [Practitioner]. I found no data on the phrase "in this video" itself [Unsourced].
5. **Open on a concrete case or on the misconception, never on a definition.** The first sentence names a specific situation, such as a customer, a value, or a bug. The abstraction comes after it. *Basis:* Grant Sanderson (3Blue1Brown): "resist the temptation to start with the general abstract thing and then populate it with examples to explain later" [Practitioner]. Muller, Sharma & Reimann (2008): students who watched a video that addressed misconceptions invested more mental effort and scored higher on the posttest than students who watched a standard exposition [Study].
6. **Average sentence 14 words or fewer. Hard cap of 20 words. One idea per sentence.** *Basis:* NPR Life Kit says "One idea per sentence" [Practitioner/broadcaster]. NPR Training says "Keep your sentences short and simple" [Practitioner]. Sorensen on Kennedy: "short speeches, short clauses and short words, wherever possible" [Practitioner]. The 14-word figure comes from an American Press Institute comprehension study that is widely quoted (8 words: 100% understood; 14: 90%; 43: under 10%), but I could not find the primary, so **treat the number as unverified**.
7. **No sentence opens with a subordinate or participial clause.** Examples to reject: "Given that…", "When it comes to…", "Hampered by…". *Basis:* NPR Training: "Beware clauses, such as 'But hampered by inexperience...' When we speak we use far fewer clauses than when we write." [Practitioner]
8. **Contractions by default.** The lint flags "do not", "it is", "you will", "we are", "cannot" and "that is" in the spoken track unless the sentence is marked as intentional emphasis. *Basis:* NPR Life Kit: "Use more contractions… use 'won't' instead of 'will not'" [Practitioner].
9. **Talk to one person.** The opening must contain "you" or "your". The whole script uses first and second person, not "users" or "one". *Basis:* Ginns, Martin & Marsh (2013) meta-analysis: conversational-style redesigns improved transfer (d = 0.54) and retention (d = 0.30) [Study]. Guo et al.: videos with "a more personal feel could be more engaging than high-fidelity studio recordings" [Study].
10. **Plan runtime at 160 wpm, and don't deliberately slow down.** Estimated seconds = words ÷ 160 × 60. Flag any card whose spoken block exceeds 30 s (80 words). *Basis:* Guo et al. (6.9M sessions): mean 156 wpm, and "faster-speaking instructors were even more engaging". The authors say this is enthusiasm, not raw speed, and their advice is "reassure them that there is no need to artificially slow down" [Study]. Rodero (2016): recognition was best at "170 (high density) and 190 (low density) words per minute" [Study]. NPR praised a two-way in which "Her first answer is less than 30 seconds long" [Practitioner].
11. **Keep one phrase (sense unit) per prompter line, about 4 to 7 words, and never break a line inside a phrase.** *Basis:* When reading aloud, the eye runs only about 2 to 3 words (about 15 letters) ahead of the voice, and the mean time lead is 561 ms (Buswell 1920, via Laubrock & Kliegl 2015) [Study]. A line that splits a phrase makes the reader guess the intonation. The 4-to-7 figure is [Derived]; vendor guidance is only "narrow columns", at least 36 pt [Vendor].
12. **Press → only at a sentence end.** A card never ends mid-sentence. *Basis:* same eye-voice-span evidence as rule 11 [Derived].
13. **Mark at most one emphasis word per sentence (bold or underline). Use `/` for a breath or short pause and `//` for a long pause.** *Basis:* the convention of audiobook producer C.C. Hogan: "/ … tells me when to breath as much as when to pause… // … for a more substantial pause" [Practitioner]. NPR Life Kit: "Change how and where you stress… Instead of getting louder, try getting quieter" [Practitioner]. No data exists on the count limit [Unsourced].
14. **Read every card aloud before recording. Rewrite any sentence you stumble on or can't say in one breath.** *Basis:* Sorensen: "The test of a text was not how it appeared to the eye but how it sounded to the ear" [Practitioner]. Media Helping Media: "read your work out loud to check for… sentences that are too long to say in one breath" [Practitioner]. NPR correspondent Frank Langfitt: "Write out what you'd like to say, but then cut most of it" [Practitioner].
15. **Banned vocabulary in the spoken track.** The sourced list is: *delve, tapestry, testament, pivotal, crucial, underscore, showcase/showcasing, meticulous, intricate/intricacies, landscape, interplay, boasts, bolstered, garner, fostering, enhance, highlighting, emphasizing, vibrant, enduring, align with, Additionally* (sentence-initial), *deep dive*. *Basis:* Wikipedia "Signs of AI writing", WP:AIVOCAB, which cites Kobak et al. 2025 and Juzek & Ward 2025. Yakura et al. show that *delve, showcase, boast, intricacies, meticulous* rose in **spoken** human language after ChatGPT [Study]. House additions that are not sourced as AI tells, but are hype words the operator dislikes: *unlock, game-changer, revolutionize, supercharge, leverage, seamless, robust, "let's dive in"* [Unsourced].
16. **Use each flagged construction at most once per script:** "It's not X, it's Y", "not just X but Y", "no X, no Y, just Z", and three-item adjective or phrase lists used for rhythm. *Basis:* Wikipedia "Signs of AI writing" (WP:AIPARALLEL, WP:RO3), citing Russell, Karpinska & Iyyer (ACL 2025) and Kriss (NYT, 2025). Note that these are text-detection findings applied to speech [Study via tertiary source].
17. **Vary sentence and segment length.** No run of 4 or more sentences within ±2 words of each other. *Basis:* NPR's Christopher Joyce: if every act and track is the same length, "Your story will sound like it was generated by a radio robot" [Practitioner]. Laan (1992): listeners told read speech from spontaneous speech with identical words 75.4% of the time, from intonation, timing and spectral cues [Study]. The ±2 threshold is [Derived].
18. **Re-hook at least every 3 minutes, and always before the 55% mark.** A re-hook is a new question, a reveal, or a change of visual form. *Basis:* MrBeast plans a "3 minute re-engagement" and another "at the 6 minute mark" [Practitioner]. Retention Rabbit: videos over 10 minutes "risk a 15% secondary viewer exodus around the 55-65% mark without re-engagement tactics" [Vendor data]. Guo et al.: "median engagement time is at most 6 minutes", regardless of video length [Study].
19. **End at most 20 s after the last teaching beat.** Put the CTA before that point. No recap-plus-goodbye outro. *Basis:* YouTube Help: end screens "can be added to the last 5–20 seconds of a video" [Platform]. Retention Rabbit: "Only 16% of viewers, on average, reach the final 10 seconds of a video" [Vendor data].
20. **Measure every upload.** Record YouTube Studio's *Intro* (share of viewers still watching at 0:30) for each episode, and compare hook variants against it. *Basis:* YouTube Help defines Intro and recommends "experiment with different styles" in the first 30 seconds [Platform]. Retention Rabbit: ">65% first-minute retention correlates with 58% higher average view duration" [Vendor data].

---

## 1. YouTube openings: what the data says about the first 15–30 seconds

### 1.1 Platform documentation (YouTube itself)

**YouTube Help, "Measure key moments for audience retention"** [Platform]
- "Intro tells you what percentage of your audience still watched your video after the first 30 seconds."
- A high intro percentage "could mean: The content in the first 30 seconds matched the viewer's expectation of the video's thumbnail and title" and "The content kept the audience interested."
- Its recommendations include "Modify the first 30 seconds of your video and experiment with different styles to find one that will keep your audience engaged."
- On Top moments: "consider introducing the compelling content earlier in the video—audience sizes typically decrease over the length of the video."
- Dips "mean that viewers are abandoning or skipping at that specific part of your video."

**YouTube Official Blog, "YouTube Creator Playbook tips: the first 15 seconds"** (Ryan Nugent, Audience Development Strategist, Aug 27, 2011) [Platform, dated]
- "Make compelling content first…"
  - "Start off with something that will immediately grab attention, whether it's what you say or a stunning visual"
  - "Make it clear what your video is about early on, so viewers aren't confused about what they're watching"
  - "Tease the rest of the video so the audience is intrigued to see where you take them."
- "…share your channel branding later. A flashy intro may look cool, but it's not the star of the video - let them see you, or your great content, first"

**YouTube Official Blog, "Four tips to hook your viewers on YouTube"** (Devin McNulty & Jeremy Kaye, Jun 24, 2014) [Platform, dated]
1. "Start with a question". CGP Grey opens with "how many countries are there?" because "The human brain will always want an answer to a question posed."
2. "Brand with a bang". Epic Rap Battles' branding "feels integrated into the content itself". This works for an entertainment show with a loud identity, and is the one pro-branding exception in YouTube's own advice.
3. "Tell them what they're going to see". "Within the first five seconds the viewer knows exactly what this video will be."
4. "Hit them with a cold opening". "Colin jumps right into action."

**YouTube Official Blog, "On YouTube's recommendation system"** (Cristos Goodrow, 2021) [Platform]
- The signals include "clicks, watchtime, survey responses, sharing, likes, and dislikes."
- "we measure what we call 'valued watchtime'—the time spent watching a video that you consider valuable", using one-to-five-star surveys.
- *Implication:* a hook that holds viewers but under-delivers is punished downstream through satisfaction signals. The hook's promise must be one the video keeps.

*Not found:* YouTube's old Creator Academy lessons now redirect, and I could not retrieve a current Creator Academy page on intros. The widely repeated claims that "Creator Insider confirmed value within seven seconds" or that "first-30-second retention is a core ranking input" appear only on third-party blogs, with no link to a YouTube video or timestamp. **Treat them as unsourced.**

### 1.2 Practitioners with verifiable track records

**MrBeast, internal onboarding memo "How to succeed in MrBeast production"** (leaked Sept 2024; full-text transcription at alexanderjarvis.com; context from Simon Willison and Tubefilter) [Practitioner]
- "As with almost every video on Youtube, the first minute has the most loss (go look). This is why we freak out so much about the first minute and go so above and beyond to make it the best we freakin can."
- The example he gives: they "lost 21 million viewers in the first minute" of a video with 60M viewers.
- His list of what makes a first minute fail: the start "wasn't well-lit, I didn't match the expectations of the clickbait, I didn't pre plan what I'd say, and we didn't front load some interesting stuff for the first minute".
- "The first minute of each video is the most important minute of each video."
- On minutes 1–3: "transition from hype to execution (generally). Stop telling people what they will be watching and start showing them."
- On the title and thumbnail: "Expectations is why… How can you know how to start your video if you don't even know what expectations the viewers have of you?"
- *Caveat:* the memo was written for a large-budget entertainment show. The transferable parts are the expectation matching, the front-loading, and "pre plan what I'd say".

**Paddy Galloway** (YouTube strategist; clients include MrBeast), numbered tips on X, 2024-05-10 [Practitioner]
- "20. Think about how your thumbnail connects to your intro, it's great to click a thumbnail and then see that imagery in the intro."
- "22. Always plan your title and thumbnail before recording, everyone knows this, few do this."
- "23. Don't waste your viewers time in your intro, get into the value asap."
- "24. The best intro doesn't feel like an intro, it seamlessly flows into the body."

**Derek Muller (Veritasium)**
- *PhD research* [Study]: Muller, Sharma & Reimann, "Raising cognitive load with linear multimedia to promote conceptual change", *Science Education* 92(2), 2008. Per the abstract, students who watched a video dialogue involving alternative conceptions reported more mental effort and scored higher on the posttest than students who saw a standard exposition.
- Scientific American's profile adds that the polished version was rated "clear" by viewers but produced no learning gain. It quotes Muller: "Some level of discomfort seems to be essential. That's when learning can really take place."
- *For openings:* naming the viewer's wrong belief early is backed by learning data, not only by retention folklore.
- *His own opening* [Observed]: "Clickbait is Unreasonably Effective" (2021, 8.3M views) opens with "Can I tell you something I'm bad at? I am terrible at making clickbait." The sponsor read comes at 0:37, after the question is set.

**Grant Sanderson (3Blue1Brown)**, interviewed on the Dropbox blog [Practitioner]
- "That bit of curiosity is the hook of the video… it is the prompt, it is that mystery that needs to be addressed."
- "making sure that you resist the temptation to start with the general abstract thing and then populate it with examples to explain later."

### 1.3 Datasets

**Retention Rabbit, "Beyond Views: The 2025 State of YouTube Audience Retention"** [Vendor data]
- *Retrieval:* the live URL returned 404 on 2026-09-30. I read the Wayback snapshot from 2026-07-25.
- *Method:* "over 10,000 YouTube videos across 1k+ creators", Q1 2024 – Q1 2025, "75+ distinct YouTube niches", mostly "early- to mid-stage creators". Features such as "value proposition" and "AI slop" were labeled by the company's own AI classifiers. The report states its findings are "not causal".
- Numbers relevant to us:
  - Average retention 23.7%. "55% of viewers lost by the 60-second mark." "Viewers decide in 8 seconds: Average 'consideration window' before major drop-off risk."
  - "Videos with a clear value proposition in the first 15 seconds see 18% higher retention at the 1-minute mark." It notes that this "was observed consistently across educational, commentary, and product-review niches."
  - Educational How-To averages 42.1% retention, the top niche. Vlogs average 21.5%.
  - "'Casual Entertainees' show a 60% drop-off in the first 30 seconds if intros are slow, versus only 35% for 'Dedicated Learners.'" Our engineers are closer to Dedicated Learners, but a slow intro still costs about a third of them.
  - "Only 16% of viewers, on average, reach the final 10 seconds of a video."
  - "Monotonous AI narration leads to an average 35% viewer drop-off within the first 45 seconds than human narration." The sentence is garbled in the original, and the methodology is not shown.
- *Weight:* this is directional support only. Never quote it as a causal effect.

**Guo, Kim & Rubin (2014), "How video production affects student engagement: An empirical study of MOOC videos"**, ACM L@S [Study]
- 6.9 million video-watching sessions across four edX courses. Its main recommendations:
  - "Shorter videos are much more engaging"; "The median engagement time is at most 6 minutes."
  - "Videos where instructors speak fairly fast and with high enthusiasm are more engaging."
  - "Videos produced with a more personal feel could be more engaging than high-fidelity studio recordings."
  - "Invest in pre-production effort."
- This is the strongest independent dataset on educational video engagement. It is from 2014 and covers edX, not YouTube.

**vidIQ / TubeBuddy.** I found intro advice (for example, keep intros "10 seconds or less") but no published study with a stated sample. The vidIQ blog was rate-limited (HTTP 429) when I tried it. **Treat vidIQ intro-length numbers as unsourced.**

### 1.4 What tech and education channels actually do in the first 15–30 s [Observed]

Captions were pulled with `yt-dlp` on 2026-09-30. Timestamps are from the caption track. View counts are as of the access date.

| Video | Opening (verbatim captions) | What it does |
|---|---|---|
| **3Blue1Brown**, "Transformers, the tech behind LLMs" (2024, 11.3M views) | [0:00] "The initials GPT stand for Generative Pretrained Transformer." … [0:20] "But the last word, that's the real key piece." … [0:31] "What I want to do with this video and the following chapters is go through a visually-driven explanation for what actually happens inside a transformer." | Starts on content, the three words of the title. Creates a gap ("the real key piece"). States the plan only at 0:31, after 30 s of substance, in one specific sentence. No self-intro. |
| **Fireship**, "Claude's Model Context Protocol is here… Let's test it" (2025, 1.4M) | [0:00] "it seems like every developer in the world is getting down with MCP right now … if you don't know what that is you're ngmi" [0:10] "people are doing crazy things with it like this guy got Claude to design 3D art in Blender" | Social proof plus stakes ("you're ngmi") in 10 s. Concrete example at 0:10. No greeting. |
| **Theo (t3.gg)**, "Turn off Claude Code's Memory" (2026-08, 122K) | [0:00] "For AI to work effectively in a codebase, it needs to know what the codebase is, where things are, and how to get stuff done." … [0:40] "If you can't tell from how I've been spinning this so far, I'm not a fan of these memory systems." | Same topic as ours. Opens on the problem, and the stance lands at about 0:40. Uses first person and an opinion. No channel intro. |
| **Veritasium**, "Clickbait is Unreasonably Effective" (2021, 8.3M) | [0:00] "Can I tell you something I'm bad at? I am terrible at making clickbait." | Direct-address question plus a personal admission. The sponsor comes at 0:37. |
| **Computerphile**, "The Problem with A.I. Slop!" (2025, 715K) | [0:00] "We're going to look at the wonderful world of AI slop, right? Um, which I actually quite like as a term…" [0:12] "…approximately 50% of the new articles appearing online are now generated by AI." | Unscripted interview register with hedges ("right?", "Um"). Gives a number by 0:13. |
| **Andrej Karpathy**, "[1hr Talk] Intro to Large Language Models" (2023, 4.2M) | [0:00] "hi everyone so recently I gave a 30-minute talk on large language models … so here we go the busy person's intro to large language models" [0:24] "a large language model is just two files" | **Counter-example.** A greeting and backstory for about 20 s. It works for a famous name and a one-hour talk. The first real idea ("just two files") arrives at 0:26 and is concrete and surprising. |
| **ByteByteGo**, "What Are AI Agents Really About?" (2025, 292K) | [0:00] "today we're exploring AI agents A transformative approach to Building Systems that's reshaping how we think about software we'll break down what they are how they work under the hood and how we can leverage them in our own projects" | **Agenda-style opening.** Uses "transformative", "reshaping", "leverage", and a three-part agenda. This is the register the operator calls slop. No retention data is public, so no causal claim. |
| **IBM Technology**, "The Four Types of Memory Every AI Agent Needs" (2026, 139K) | [0:00] "AI agents have different ways to remember stuff and each serves a different purpose. So let's take a look at the four main types of AI agent memory…" | A direct competitor on our topic. It opens with a topic statement and an agenda, not a case. |

**Pattern:**
- The high-view explainers (3B1B, Fireship, Veritasium) put content, a question, or stakes in the first sentence.
- They either skip the plan statement or give it once, specifically, after substance.
- None opens with a self-introduction, except Karpathy, whose name is the draw.

### 1.5 Answers to the specific questions

- **Introduce yourself or the channel early?** No, not before the hook. YouTube's own Playbook says "share your channel branding later", and the observed tech channels don't do it. For a co-branded show, put "Rasa × Prof Rod" in the lower third or ticker (it is already there), and say at most one short line after the hook if needed. There is no dataset isolating the cost of a self-intro [Unsourced as data]. The advice rests on platform guidance and consistent practice.
- **Say "in this video we will…"?** Avoid it as an agenda list. YouTube's 2014 tip 3 and the Retention Rabbit correlation support stating what the viewer gets. MrBeast, Galloway #24, and the 3B1B example support doing it in one concrete sentence, then showing. If you use a plan sentence, make it specific and put it after the first concrete beat, as 3B1B does at 0:31.
- **How to state the payoff without the cliché:**
  - Phrase it as a capability in the viewer's own nouns: "each value your agent keeps", not "memory in AI systems".
  - Use a question the viewer can't yet answer: who wrote "verified"? That is Loewenstein's information gap (§3.2).
  - Or use a consequence they care about: the agent trusts something nobody checked.
  - Say it once.

---

## 2. Writing for teleprompter and spoken delivery

### 2.1 Speaking rate (numbers)

| Measure | Value | Source |
|---|---|---|
| MOOC instructors, measured | 48–254 wpm, mean 156, SD 31. Faster was generally more engaging. The 145–165 wpm bucket was "the least energetic". | Guo, Kim & Rubin 2014 [Study] |
| Radio news, best recognition | "between 170 (high density) and 190 (low density) words per minute". At 230, "the listener is incapable of maintaining and processing the incoming information" (Journalist's Resource summary). | Rodero, *Media Psychology* 19(2), 2016 [Study] |
| Oral reading, adults | 183 wpm (77 studies, 5,965 participants); silent reading of non-fiction 238 wpm | Brysbaert 2019 meta-analysis, *J. Memory & Language* [Study; figures via abstract/search, full text not re-read] |
| Prompter scroll guidance | "125 to 150 words per minute for most people"; "150 to 165 WPM" for fast-paced creator content | Teleprompter.com [Vendor] |

**Studio number:**
- Plan at **160 wpm**, so 40 words ≈ 15 s and 80 words ≈ 30 s.
- Expect Rod to land between 150 and 190 wpm.
- Guo's warning: speed is "merely a surface feature that correlates with enthusiasm". The fix is energy, not a faster scroll.

### 2.2 Sentences and wording (writing for the ear)

**NPR Training, "'Would you say it that way?'"** (Alison MacAdam, 2015) [Practitioner]
- The model opening from host Steve Inskeep: "We have a story involving a rare moment of national joy for Afghanistan. It involves cricket. You have no idea how huge cricket is in that part of the world."
- "Imagine writing the sentence 'It involves cricket' in a print piece. It would look childish. But if you listen, it sounds natural."
- "Beware clauses… When we speak we use far fewer clauses than when we write."
- "Keep your sentences short and simple." It quotes Jonathan Kern (*Sound Reporting*): "time goes in only one direction; listeners can't go back".
- "Repeating words is not always bad… Better to say 'tornado' twice." This means don't rotate synonyms. Say "value" every time, not "value / slot / field / datum".
- "Be straightforward… If it's a big game, just say so."

**NPR Life Kit, "Need to write a toast or a script? Here are 7 tips"** (Abē Levine with host Marielle Segarra, 2023) [Practitioner]
- "Sometimes, a 25-cent word is better than a $2 word… saying 'the vehicle' instead of 'the car.' Why would you say that? No one talks like that."
- "One idea per sentence."
- "Say it aloud… Do I sound like me?" Segarra starts takes with "Hey mom…" and cuts it later.
- "Use more contractions."
- "Mix up your tone… Instead of getting louder, try getting quieter or adding a rising curious tone."

**NPR Training, "Reporter two-ways: how to sound natural, even with a script"** (MacAdam, 2016) [Practitioner]
- A listener complaint: answers are "clearly scripted… As listeners we see right through that." An NPR executive called that sound "radio death".
- Kern: "when the reporter and host are both reading from a script, the result is stilted and artificial… sentences whose syntax works better on the page than on the radio".
- Its fix is key-point bullets, not word-for-word scripts, where accuracy allows. Frank Langfitt: "Write out what you'd like to say, but then cut most of it. Anything you could get wrong — numbers, dates — write them down."
- "Her first answer is less than 30 seconds long, which helps to maintain the conversational quality."
- *For us:* sections with no exact claims (transitions, reactions) could be written as bullets that Rod says in his own words. Numbers, code names and claims stay verbatim.

**Speechwriting**, Ted Sorensen on JFK, quoted by the JFK Library from Sorensen's *Kennedy*, pp. 60–61 [Practitioner]
- "[S]hort speeches, short clauses and short words, wherever possible."
- "The test of a text was not how it appeared to the eye but how it sounded to the ear."

**Sentence-length comprehension (API).** "With average sentences of 8 words or less, readers understood 100% of the story. At 14 words… 90%… At 43 words… less than 10%." This is attributed to the American Press Institute and quoted by Ann Wylie. The primary study, year and authors could **not be located**. Use it as a heuristic, not evidence.

### 2.3 Why scripted speech sounds robotic

- **Laan (1992)**, "Perceptual differences between spontaneous and read aloud speech", Univ. of Amsterdam [Study, small: 2 speakers, 17 listeners]
  - Speakers read their own transcribed spontaneous speech with identical words. Listeners still classified the style correctly 75.4% of the time.
  - Swapping pitch, duration and energy showed that "intonation, phoneme durations, and spectral features all contain cues".
  - The paper describes read speech as having "grammatical sentences, regular speech rate and pause structure, a formal intonation, and careful articulation". Spontaneous speech has "irregular and sometimes filled pauses, a vivid intonation".
  - *Implication:* wording alone doesn't fix it. Regular rhythm and uniform pauses give reading away, which is why rules 13 and 17 target pause variety and length variety.
- **Christopher Joyce, NPR Training "Campfire tales"** (2016) [Practitioner]: "You don't want Acts 1 through 5 each being 15 seconds… Your story will sound like it was generated by a radio robot."
- **Eye-voice span.** Laubrock & Kliegl (2015), *Frontiers in Psychology* [Study]
  - Mean temporal EVS was 561 ms. Buswell (1920) reported "on the order of 15 letters (or two to three words)" for college students.
  - Readers keep the span at "about 10 characters" by adjusting fixations.
  - *Implication:* a prompter reader sees only about one phrase ahead. If a line break or card break falls mid-phrase, the intonation contour is planned blind, and that produces the flat "reading" sound [Derived].

### 2.4 Prompter layout and marking

- **Vendor guidance (Teleprompter.com)** [Vendor]:
  - Font "at least 36pt", "1.5 line spacing", narrow text column.
  - Screen "as close to the lens as possible".
  - "Read one line ahead of your voice", with about "a half-second of preview time". This matches the 561 ms EVS.
  - Mark pauses with ellipses or "Hard line breaks at natural breathing points".
  - "Three-Read Method": read silently, read aloud, then read in the app at speed.
- **Line length.** Vendors disagree, with published figures ranging from 4–6 words to 15–20 words per line. No study was found. Recommended studio rule: **one phrase per line, 4–7 words** [Derived from EVS].
- **Marking conventions** (C.C. Hogan, audiobook producer) [Practitioner]:
  - "/ - single slash. This is like a comma, but it serves to tell me when to breath as much as when to pause."
  - "// - double slash… for a more substantial pause; perhaps letting something sink in."
  - "Underline. This tells me what to emphasise." Hogan adds that marking up "serves as a rehearsal".
- **For this studio**, where the host presses → himself:
  - Each card holds whole sentences.
  - The last line before → ends a thought.
  - Put emphasis on the one new word in each sentence, which in English is usually near the end [Unsourced, standard voice coaching].

---

## 3. YouTube-native dialogue

### 3.1 Conversational register and direct address

- **Ginns, Martin & Marsh (2013)**, *Educational Psychology Review* 25, meta-analysis of conversational-style instruction [Study]
  - Effects on transfer d = 0.54 and retention d = 0.30. Also perceived friendliness d = 0.46 and effective cognitive processing d = 0.62.
  - Per secondary summaries, effects were small and non-significant in studies longer than 35 minutes. This is a boundary to know about, though not relevant for a 10-minute video.
- **Guo et al.:** a personal feel beat studio polish. edX staff noted that Khan-style instructors sat "'on the same level' as the student rather than talking at the student in 'lecturer mode'" [Study].
- **NPR's Rachel Martin**, on trying to sound like "an NPR reporter": "I was pretending to be this other person… You just gotta throw all that out the window." [Practitioner] This is the persona warning. Rod should sound like Rod, not like "a YouTuber".

### 3.2 Open loops and curiosity gaps

- **Loewenstein (1994)**, "The psychology of curiosity", *Psychological Bulletin* 116(1) [Study]: curiosity arises "when attention becomes focused on a gap in one's knowledge". A small amount of information raises curiosity more than none at all. *Craft rule:* reveal part of the answer. For example, "sometimes it's your code, sometimes it's the model" leaves open which is which.
- **Kang et al. (2009)**, "The wick in the candle of learning", *Psychological Science* 20(8) [Study]: in trivia tasks, higher curiosity predicted better recall of surprising answers 1–2 weeks later. So open loops help retention of the content, not only watch time.
- **NPR's Christopher Joyce** [Practitioner]: "Raise a question in the listener's mind… 'Gee, what happened next?' Then answer that question." Also: "They seduce and tease the listener at the beginning… revealing the details bit by bit."
- **Discipline:** close every loop you open. YouTube's satisfaction surveys (Goodrow 2021) are the mechanism that punishes a tease without a payoff [Platform].

### 3.3 Pattern interrupts and re-hooks

- MrBeast plans a "3 minute re-engagement" and another "at the 6 minute mark". His reason: "they could get bored of the story and click off" [Practitioner].
- Retention Rabbit: the mid-video slump around 55–65% in videos over 10 minutes; "Pacing changes or visual shifts are key to re-engaging viewers" [Vendor data].
- Guo et al.: videos that "intersperse an instructor's talking head with slides are more engaging than slides alone", so switching between camera and visual is itself a re-engagement [Study].
- NPR's Joyce on "signposts": "a sentence or two telling the listener, in essence, 'OK, we've dealt with that part of the story, and now we're moving on'" [Practitioner].
- *Studio form for a re-hook:* a new question plus a change of visual form, such as camera → diagram, or diagram → real run.

### 3.4 Endings

- YouTube Help: end screens go in "the last 5–20 seconds"; the video must be at least 25 s long, and you should "consider the video's last 20 seconds when editing it" [Platform].
- Retention Rabbit: only 16% reach the final 10 s, so "Don't wait if only 16% see the end" with the CTA [Vendor data].
- **Studio rule:**
  - The last teaching line is the takeaway in one sentence.
  - Then one forward pointer ("next: how those values reach the prompt"). The episode brief already defers context to the next video.
  - Then 5–20 s of end screen.
  - No "so to recap, today we covered…" block [Unsourced as a specific measured effect].

### 3.5 What makes a spoken tech script sound AI-generated (tells to lint)

**Evidence that these tells are real and audible:**
- Yakura et al., "Empirical evidence of Large Language Model's influence on human spoken communication" (arXiv 2409.01754) [Study]
  - Version 1 analyzed about 280,000 English videos from over 20,000 academic-institution YouTube channels.
  - Version 4 (2026) analyzes 737,083 hours from 824,634 podcast episodes screened for unscripted speech, plus a preregistered experiment with N = 496.
  - Words "preferentially generated by ChatGPT, such as 'delve,' 'showcase,' 'boast,' 'intricacies' and 'meticulous'" rose abruptly in spontaneous human speech after ChatGPT's release.
  - Listeners are now primed to hear these words as machine-flavored.
- Wikipedia "Signs of AI writing" (community guide, citing Kobak et al. 2025 *Science Advances*, Juzek & Ward 2025, Russell et al. ACL 2025, and others) [tertiary, well-referenced]. Relevant spoken-script tells:
  - **AI vocabulary.** See rule 15. The page notes the list drifts by model era: *delve* peaked in 2023–early 2024; the mid-2025-onward set is *emphasizing, enhance, highlighting, showcasing*.
  - **Negative parallelisms.** "Not only … but …", "It is not just …, it's …", "It's not …, it's …", "no …, no …, just …".
  - **Rule of three.** "adjective, adjective, adjective" or "short phrase, short phrase, and short phrase", used "to make superficial analyses appear more comprehensive".
  - **Undue significance.** "stands/serves as", "is a testament", "pivotal role", "reflects broader".
  - **Avoiding plain "is".** "serves as", "stands as", "functions as", "represents".
  - **Vague attributions.** "Experts argue", "Observers have cited". In our current hook, "almost nobody asks" is this pattern.
  - **Outline-like conclusions about "challenges and future prospects".**
  - **Em-dash punch-ups.** In speech this shows up as a dramatic pause before a reveal on every sentence.
- **Retention Rabbit** claims "heavily AI-generated or 'low-effort AI slop'" videos show "70% lower audience retention". The classifier and method are undisclosed [Vendor data, weak].

**Spoken-specific slop tells.** These are observed in the current script and in the ByteByteGo opening. I have no dataset for them [Unsourced as data]:
- **Teaser formulas:** "Here's the thing", "Here's the question almost nobody asks", "The short answer:", "Let's break it down", "under the hood", "Let's dive in".
- **Restating the title aloud** as a sentence ("AI agent memory: how agents remember, and who gets to write it.").
- **Saying the thesis 2–3 times in 40 s** with light rewording, the way a model pads to a length.
- **Uniform short-sentence cadence** with fragments used for drama ("Sometimes it's your code. Sometimes it's the model.") repeated as a device. Once is human; three times is a template. This connects to Joyce's "radio robot" point.
- **Abstract nouns where a person would use a thing:** "named values kept outside the model" versus "a note the agent writes down".

---

## 4. The opening card for "AI agent memory: how agents remember, and who gets to write it"

### 4.1 What the current card does (from `src/content/slides/rasa/concepts-01-agent-memory/01-hook.md`)

- 117 spoken words, 11 sentences, one of them 30 words long. That is about 44 s at 160 wpm, three times the 15-s budget (rule 1).
- Good: it opens on a concrete case ("A customer says the checking one") and uses "your agent" (rules 5 and 9).
- Problems:
  - It reads the full title aloud (§3.5).
  - It states the "who writes it" thesis three times (§3.5).
  - "Here's the question almost nobody asks" is a teaser formula plus a vague attribution (§3.5).
  - "The short answer:" introduces a 30-word definition (rules 6 and 5).
  - It ends by repeating a line it already said ("The model is one of the writers. For some values, it shouldn't be.").
  - It never echoes the thumbnail words "WHO / WROTE IT?" in those words (rule 2).

### 4.2 Three alternative 15-second openings (≤ 40 spoken words each)

The rules apply to all three:
- Rod is on camera. There is no greeting or name; the lower third carries "Rasa × Prof Rod".
- The title stays on screen, not in the voice.
- `/` marks a short pause and `//` a long pause. **Bold** marks the one emphasized word per sentence.

**Opening A: misconception first (39 words, about 15 s)**

> Your agent says this customer is **verified**. //
> Who wrote that? /
> The easy answer is the **model**, /
> because it heard the whole chat. //
> That's the **mistake**. /
> Here's who should write each value your agent keeps, /
> and how long it **lasts**.

*Evidence applied:*
- Muller et al. 2008: state the misconception, then contradict it. The misconception matches the episode brief's `misconception` field.
- YouTube Help Intro metric, MrBeast and Galloway #20: "Who wrote that?" is the thumbnail's line, heard by second 3.
- Retention Rabbit: the value proposition is stated by about second 13.
- YouTube 2014 tip 1: a question.
- Ginns 2013: "your agent".
- NPR: short sentences, no clauses up front.
- Rule 16: no "not X, it's Y" construction.

*Risk:* "Here's who should…" is close to a teaser formula. If it sounds canned when read aloud, swap in "So: who should write each value your agent keeps, and for how long?"

**Opening B: the scene, shown not told (38 words, about 14 s)**

> A customer calls about a lost **card**. /
> Your agent notes the card, / the reason, / and whether they're verified. //
> That's its **memory**. /
> Each note has a different **writer**. //
> Pick the wrong writer, / and your agent trusts something nobody **checked**.

*Evidence applied:*
- Sanderson: example before abstraction. MrBeast: "stop telling… start showing". NPR's Inskeep model: short, plain, concrete.
- Galloway #20: Rod can hold up the sticky-note prop from the thumbnail on "notes".
- Kang 2009 and Loewenstein: it ends on an unresolved consequence (which writer is wrong?), a partial reveal that opens a gap.
- It says "memory", the title's keyword, by second 8 (YouTube Help: match the title).

*Risk:*
- The three-item list (card, reason, verified) is content, since it names the three writers the video teaches (tool, model, user's tap). Keep it only if those three map one-to-one onto the later cards. Otherwise cut it to two items to avoid a rule-of-three cadence (rule 16).
- This opening delivers no explicit "you'll learn…" line. It relies on the thumbnail and title for the promise. That is fine per YouTube 2014 tip 4 (cold open) but weaker on the Retention Rabbit value-proposition correlation.

**Opening C: a direct question to the engineer (40 words, about 15 s)**

> If your agent remembers a customer is verified, / who wrote it? //
> Your **code**, / or the **model**? /
> If you had to think about it, / that's the **problem**. //
> The fix: / one rule per value. /
> Who writes it, / and how long it **lasts**.

*Evidence applied:*
- YouTube 2014 tip 1 (open with a question, CGP Grey) and Veritasium's "Can I tell you something…?" direct address.
- Loewenstein: a two-option gap the viewer can't close yet.
- Retention Rabbit: the explicit payoff ("one rule per value") by about second 12.
- Ginns and Mayer's personalization: second person throughout.
- Rule 8: contractions.
- It speaks to the brief's `viewerJob` ("decide, for every value… who may write it and how long it lasts").

*Risk:*
- It opens with an "If" clause. That clause is short (8 words) and conditional, not participial, so rule 7 is not breached, but read it aloud to check.
- "that's the problem" slightly overstates. If the brief's evidence doesn't support calling uncertainty a defect, use "that's worth ten minutes" instead.

### 4.3 How to pick among them

- Record all three in one sitting as separate takes. A and C are the closest to the published evidence; B is the most "human scene" and depends on delivery.
- After publishing, compare YouTube Studio's Intro (0:30) and first-minute retention against the series baseline (rule 20).
- YouTube's "Test & compare" feature tests thumbnails and titles, not intros. Intro variants can only be compared across episodes, not within one video [Unsourced as a documented limitation; verify in Studio].

---

## Source list (all accessed 2026-09-30)

**YouTube (platform)**
1. YouTube Help, "Measure key moments for audience retention". https://support.google.com/youtube/answer/9314415?hl=en
2. YouTube Help, "Add end screens to videos". https://support.google.com/youtube/answer/6388789?hl=en
3. Ryan Nugent, "YouTube Creator Playbook tips: the first 15 seconds", YouTube Official Blog, Aug 27, 2011. https://blog.youtube/creator-and-artist-stories/youtube-creator-playbook-tips-first-15/
4. Devin McNulty & Jeremy Kaye, "Four tips to hook your viewers on YouTube", YouTube Official Blog, Jun 24, 2014. https://blog.youtube/creator-and-artist-stories/four-tips-to-hook-your-viewers-on/
5. Cristos Goodrow, "On YouTube's recommendation system", YouTube Official Blog, 2021. https://blog.youtube/inside-youtube/on-youtubes-recommendation-system/

**Practitioners**
6. MrBeast, "How to succeed in MrBeast production" (leaked internal memo, Sept 2024), full-text transcription. https://www.alexanderjarvis.com/memo-how-to-succeed-in-mrbeast-production/. Context: Simon Willison, https://simonwillison.net/2024/Sep/15/how-to-succeed-in-mrbeast-production/ ; Tubefilter, https://www.tubefilter.com/2024/09/17/mrbeast-internal-production-guide-leaked-key-points/
7. Paddy Galloway, numbered YouTube tips on X, 2024-05-10. https://x.com/PaddyG96/status/1788967959882346991
8. Grant Sanderson interview, Dropbox blog. https://blog.dropbox.com/topics/work-culture/grant-sanderson-channels-his-passion-for-math-into-marvelously-i
9. "How YouTube Star Derek Muller of Veritasium Is Challenging Scientific Misconceptions", Scientific American. https://www.scientificamerican.com/article/how-youtube-star-derek-muller-of-veritasium-is-challenging-scientific/
10. Alison MacAdam, "'Would you say it that way?' Tips on writing for your voice", NPR Training, Feb 25, 2015. https://training.npr.org/2015/02/25/would-you-say-it-that-way-tips-on-writing-for-your-voice/
11. Alison MacAdam, "Reporter two-ways: how to sound natural, even with a script", NPR Training, 2016. https://www.npr.org/sections/npr-training/2025/05/28/g-s1-67598/reporter-two-ways-how-to-sound-natural-even-with-a-script
12. Christopher Joyce, "Campfire tales: The essentials of writing for radio", NPR Training, 2016. https://training.npr.org/2015/03/20/campfire-tales-the-essentials-of-writing-for-radio/
13. Abē Levine (with Marielle Segarra), "Need to write a toast or a script? Here are 7 tips…", NPR Life Kit, Feb 17, 2023. https://www.npr.org/2023/02/17/1156597697/how-to-write-script-speech-podcast-voice
14. JFK Library, "Analyzing the Rhetoric of JFK's Inaugural Address" (quotes Sorensen, *Kennedy*, pp. 60–61). https://www.jfklibrary.org/sites/default/files/2020-06/Rhetoric%20of%20the%20Inaugural%20Address%202020.pdf
15. Media Helping Media, "Quick Guide: Writing a radio news script". https://mediahelpingmedia.org/quick-guides/writing-a-radio-news-script/
16. C.C. Hogan, "Preparing a script for recording" (audiobook marking conventions). https://cchogan.com/audiobook-tips-a-short-guide/preparing-a-script-for-recording/
17. Teleprompter.com, "How to Read a Teleprompter Naturally" [vendor]. https://www.teleprompter.com/blog/how-to-read-a-teleprompter-naturally-and-engage-your-audience

**Studies and datasets**
18. Guo, P. J., Kim, J., & Rubin, R. (2014). How video production affects student engagement: An empirical study of MOOC videos. *ACM L@S*. https://summeracademy.academic.wlu.edu/files/2020/07/Guo-et-al-2014-videos-and-student-engagement.pdf (DOI 10.1145/2556325.2566239)
19. Retention Rabbit, "Beyond Views: The 2025 State of YouTube Audience Retention" [vendor]. The live URL returned 404; read via Wayback snapshot 2026-07-25: http://web.archive.org/web/20260725211359/https://www.retentionrabbit.com/blog/2025-youtube-audience-retention-benchmark-report
20. Muller, D. A., Sharma, M. D., & Reimann, P. (2008). Raising cognitive load with linear multimedia to promote conceptual change. *Science Education*, 92(2), 278–296. https://onlinelibrary.wiley.com/doi/10.1002/sce.20244 (the publisher page returned 403; abstract read via index listings)
21. Rodero, E. (2016). Influence of speech rate and information density on recognition: The moderate dynamic mechanism. *Media Psychology*, 19(2), 224–242. https://www.tandfonline.com/doi/full/10.1080/15213269.2014.1002942 ; summary at https://journalistsresource.org/media/radio-news-pace-words/
22. Brysbaert, M. (2019). How many words do we read per minute? *Journal of Memory and Language*, 109, 104047. https://www.sciencedirect.com/science/article/abs/pii/S0749596X19300786 (figures via abstract and search summary)
23. Laubrock, J., & Kliegl, R. (2015). The eye-voice span during reading aloud. *Frontiers in Psychology*, 6:1432. https://www.frontiersin.org/journals/psychology/articles/10.3389/fpsyg.2015.01432/full
24. Laan, G. P. M. (1992). Perceptual differences between spontaneous and read aloud speech. *Proc. Inst. of Phonetic Sciences Amsterdam*, 16, 65–79. https://www.fon.hum.uva.nl/archive/1992/Proc16Laan.pdf
25. Ginns, P., Martin, A. J., & Marsh, H. W. (2013). Designing instructional text in a conversational style: A meta-analysis. *Educational Psychology Review*, 25, 445–472. https://eric.ed.gov/?id=EJ1036785
26. Loewenstein, G. (1994). The psychology of curiosity: A review and reinterpretation. *Psychological Bulletin*, 116(1), 75–98. https://www.researchgate.net/publication/232440476_The_Psychology_of_Curiosity_A_Review_and_Reinterpretation (abstract-level)
27. Kang, M. J., et al. (2009). The wick in the candle of learning. *Psychological Science*, 20(8), 963–973. https://pubmed.ncbi.nlm.nih.gov/19619181/ (abstract-level)
28. Yakura, H., et al. Empirical evidence of Large Language Model's influence on human spoken communication. arXiv:2409.01754 (v1 and v4). https://arxiv.org/abs/2409.01754
29. Wikipedia, "Wikipedia:Signs of AI writing" (WikiProject AI Cleanup; raw wikitext read). https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing
30. Ann Wylie, "How long should a sentence be?" (quotes the American Press Institute figures; primary not located). https://www.wyliecomm.com/how-long-should-a-sentence-be/

**Observed videos** (captions via `yt-dlp`, 2026-09-30)
31. 3Blue1Brown, "Transformers, the tech behind LLMs". https://www.youtube.com/watch?v=wjZofJX0v4M
32. Fireship, "Claude's Model Context Protocol is here... Let's test it". https://www.youtube.com/watch?v=HyzlYwjoXOQ
33. Theo - t3.gg, "Turn off Claude Code's Memory". https://www.youtube.com/watch?v=Jf54k7tFeEc
34. Veritasium, "Clickbait is Unreasonably Effective". https://www.youtube.com/watch?v=S2xHZPH5Sng
35. Computerphile, "The Problem with A.I. Slop!". https://www.youtube.com/watch?v=vrTrOCQZoQE
36. Andrej Karpathy, "[1hr Talk] Intro to Large Language Models". https://www.youtube.com/watch?v=zjkBMFhNj_g
37. ByteByteGo, "What Are AI Agents Really About?". https://www.youtube.com/watch?v=eHEHE2fpnWQ
38. IBM Technology, "The Four Types of Memory Every AI Agent Needs". https://www.youtube.com/watch?v=BacJ6sEhqMo

**Tried and not usable:** vidIQ blog (HTTP 429); BBC Academy writing guidance (no current page found); DINFOS Broadcast Writing Style Guide (PDF did not download); pressbooks-hosted broadcast textbooks (HTTP 403); claims attributed to YouTube Creator Insider about "7 seconds" or "core ranking input" (no primary YouTube source found).
