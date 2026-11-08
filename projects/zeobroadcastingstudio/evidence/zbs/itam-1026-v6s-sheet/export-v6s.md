# ITAM class, 26 Oct 2026: Lucy's assistant remembers everything, so why does it recommend the wrong supplier? — every slide as text

Exported from the episode file `ep-26-v6s.json`, sha256 `01fb942564a7220b020aef2799d55ccfd9f718c41fccf61ce879ec285bfbbebe` (58 cards). v6s: v6q plus two row fixes (n00-lucy fragment with ellipsis, n01-roles rows word for word from the script); labels as v6q. layout gate on the ENG-UK build: PASS (198 card states, 0 findings). For review only; the source of truth stays the JSON. On-screen text is what the student sees. Spoken is what Rod reads at the card, and each press adds its own line. Terminal recordings (casts) are real outputs of the class code and are not changed by the revision.

## The class plan

**Title:** Lucy's assistant remembers everything, so why does it recommend the wrong supplier?

**Who it is for:** amanda (practitioner); also priya

**What the student should be able to do:** Rebuild Lucy's shop case from its October delivery records, find where the assistant's memory goes wrong, and give Lucy a recommendation that shows its evidence and its limits.

**Before the class:**
- Python functions, dictionaries and lists.
- The earlier classes: the kinds of agent memory and the write decision with Jev.
- A Google account for the Colab notebooks, or a local Python setup (the notebook says which cells need which).

**Promise:** Follow one case in Lucy's ice cream shop, deliveries from October 6 to 16, through tables, documents, a graph and a similarity search. Ask the same supplier question of each, inspect the recorded results, find where each one misleads, and finish with a recommendation Lucy can defend.

**Misconception it corrects:** An assistant that stores everything, in one kind of store, remembers well. What it must remember (what happened, what we concluded, what Lucy requires, what relates) is a different question from how it stores and retrieves it.

**Out of scope:**
- Training or fine-tuning a model.
- Any claim about a model's accuracy: the demos show what the code computed.
- A benchmark of database products: the stores are small ones built for the class.
- Production scale: the data is six deliveries and one complaint in one shop, from October 6 to 16.
- SQL injection, timing comparisons, schema drift, session and transport wiring, write consistency and deletion across stores: optional notebook sections.

**Objectives:**
- **b0** Say where the last class stopped and what today adds to it. *Check:* The write decision came first, and today asks what must survive it.
- **b1** Separate what the assistant must remember from how it stores and finds it. *Check:* Name the four roles and give one role that two different representations could hold.
- **b2** Tell an observation from an interpretation and rebuild Thursday from records. *Check:* Say which statements about Thursday a record supports and which it does not.
- **b3** Find one supplier stored under two names and say what the merge assumes. *Check:* Say what evidence the merge rests on and what would show it wrong.
- **b4** Show why a saved summary goes out of date. *Check:* Say why "2 late of 3 as of Oct 15" was right then and the wrong thing to show on Oct 16.
- **b5** Trace a complaint through tables and a graph and say which links are recorded and which are proposed. *Check:* Name the missing link and what would settle it.
- **b6** Say what a similarity search returns and what it does not establish. *Check:* Say which result counts late deliveries and which only resembles the question.
- **b7** Give Lucy a recommendation with evidence and limits, and say what the Jev demo does and does not do. *Check:* Say which function asks Jev, which starts the hosted session, and that the demo prints a selection and writes nothing.

## Beat and objective table, generated from the live card order

| Beat | Objective | Cards in order |
|---|---|---|
| Opening | b0 | 00-standby, 00-title, 00-intro, n00-lucy, n00-check, 00-bridge, 02-second, 02-after, 02-guard-q, 02-takeaway |
| Two questions that are not the same | b1 | n01-roles, 01-event |
| Beat 1 | b2 | n1-predict, 02-log-code, 02-log-out, n1-slip, 02-rule-code, n1-repair |
| Beat 2 | b3 | n2-predict, 03-doc-write, 03-doc-find, 03-doc-out, n2-split, 05-one-id |
| Beat 3 | b4 | n3-predict, 02-fact-code, 04-stale, n3-stale, n3-repair |
| Beat 4 | b5 | n4-predict, 02-sql-code, 02-sql-out, 03-graph-write, 03-graph-fix, 03-graph-out, n4-graph, n4-repair |
| Beat 5 | b6 | n5-predict, 03-vec-read, 03-vec-out, 04-vector, n5-results, n5-repair |
| Beat 6 | b7 | n6-predict, 04-answers, n6-assemble, 05-jev-question, 05-jev-answers, 05-decide, 05-agent, 05-answer, n6-exercise, n6-recommend, 05-laptop, 05-takeaway |
| Close | b0 | 99-end, 05-community, 05-outro |

### 00-standby — Starting soon (standby) — card 1

**On screen:** Lucy has to decide whom to call about Saturday's strawberries, and two readings of her records disagree

**Footer:** Lucy's assistant remembers everything: why does it still recommend the wrong supplier?

**Spoken:** This is the waiting screen, so give people a minute to settle in. Today you investigate. The decision is whom Lucy should call first about Saturday's strawberry delivery. Lucy's assistant remembers everything, and it can still point her to the wrong supplier. By the end you can say why, and you can give Lucy a better recommendation.

**Rows:**
- 07:00

## Opening

*Question:* What does Lucy have to decide on Friday, and what would you check before you trust either piece of advice?  
*Payoff:* The class starts inside the shop with a real decision and two pieces of conflicting evidence, then picks up where the write decision stopped.

### 00-title — Prof Rod (title) — card 2

**On screen:** Lucy's assistant remembers everything, so why does it recommend the wrong supplier?

**Footer:** Lucy's ice cream shop, the OpenAI Agents API and Jev, run as code

**Spoken:** Last week we built the write decision for an agent's memory. Today we use it on a real problem. A place that keeps information so a program can read it back later is called a store, and that is the word we use. The shop data is made up for the class. The results you see come from recorded runs of the class code. When I show something we measured or a reply that was saved, I'll say so.

### 00-intro — Prof Rod (intro) — card 3

**On screen:** Today we investigate one shop case and work out advice Lucy can defend

**Spoken:** Intro plays by itself.

### n00-lucy — Opening (cheat) — card 4

**On screen:** On Friday afternoon Lucy has to decide whom to call about Saturday's strawberries, and two readings of her records disagree

**Spoken:** It is Friday afternoon in Lucy's ice cream shop. Saturday needs strawberry, and Thursday's strawberries came late and warm. A customer, Marta, has complained about a melted cone, and nobody is sure the complaint belongs to that delivery. Lucy asks whom she should call first about the strawberry delivery. One reading of the records searches by meaning, and its top passage is about Lacteos Sur, whose cream arrived 80 minutes late. Another reading counts the late deliveries, and it points to Fresas del Norte, with two late deliveries against one for Lacteos Sur. Lucy has to decide what to trust before she calls. Notice what the decision is. It is whom to contact first about a strawberry delivery. It is not a ruling on which supplier to buy from. The shop is a case we built for the class, and the two readings are the real outputs the code printed.

**Rows:**
- Decision | Whom to call first about Saturday's strawberries
- Reading 1 | Search by meaning, top passage: Lacteos Sur cream arrived 80 minut...
- Reading 2 | Count of late deliveries: Fresas del Norte 2, Lacteos Sur 1

### n00-check — Your turn (question) — card 5

**On screen:** What would you need to check before you follow either reading?

**Spoken:** Before we look at a single table, here is your first job. You do not need to know any databases for this. What would you want to check before you follow either reading? Put your list in the chat and keep it. At the end we see how many of your checks we ran. Here is a model of a good list. When did each delivery arrive, how are late and on time decided, are two supplier names really one company, and does the complaint name a delivery?

**Question for the chat:** What would you want to check before you follow either reading? When did each delivery arrive, how are late and on time decided, are two supplier names really one company, and does the complaint name a delivery?
**Model answer:** When did each delivery arrive, how are late and on time decided, are two supplier names really one company, and does the complaint name a delivery?
**Why:** A good list asks about times, the rule for late, the identity of the supplier and the link from the complaint to a delivery. We compare it with the checks we run today.

### 00-bridge — Opening (cheat) — card 6

**On screen:** Last week's write decision leads to today's question about what must survive

**Spoken:** Here is where we stopped last week. An assistant that stores everything it hears gets buried, and one that stores nothing forgets. So we built the write decision. Jev, our advisor, picks one label from a fixed set of memory labels and reports a probability for its pick. Our code accepts the advice only when that reported number reaches a threshold we set, 0.70 in the demo. The threshold is a setting we chose for the demo, and the reported probability is the model's own number, not a measured accuracy. The next four cards recap last week's two finishing examples with their real numbers. Today asks the next question. Once something is remembered, what has to survive, and in what form? Check yourself. Which came first last week, and what does today add? The write decision came first, and today asks what must survive it.

**Rows:**
- Covered | Facts as files, storage designs and the typed question for Jev.
- Covered | Finding similar memories and writing at the 0.70 line.
- Next | The last two examples of the write decision, and what they teach.
- Today | Lucy's shop case, and what the assistant must remember.

### 02-second — Last week (replay) — card 7

**On screen:** A closed supplier scored only 0.51, so the code held the write for Lucy

**Spoken:** Here are the next three sentences, which we also wrote for the class. One is a brand new supplier. One is a supplier that closed. One is an oat milk fact that changed.

- Press 0: *A new vanilla supplier was added without asking Jev.* — Nothing similar was in memory.
- Press 1: *Jev suggested delete at 0.51, so the code held the write and deleted nothing.* — A weak delete never reaches the store. Spoken: Jev suggested a delete at only 0.51. The guard held the write for Lucy to review, so nothing was deleted.
- Press 2: *The oat milk change scored update at 0.92 and was applied.* — The certified milk replaced the old fact. Spoken: The oat milk change came back as an update at 0.92. The code applied it.

### 02-after — Last week (replay) — card 8

**On screen:** Every updated memory still holds the text it replaced

**Spoken:** Now we look at the store afterwards. The two updates kept the old text in a was field. The trash is empty, because the weak delete and the weak update were both held for Lucy to review.

- Press 0: *The store holds six memories after the six sentences.* — One was added and two were updated.
- Press 1: *The two updated memories keep their old text under was.* — The was field retains the previous wording for inspection or a later text correction. Spoken: Memories three and five show their old text under was. The was field retains the previous wording for inspection or a later text correction.

### 02-guard-q — Last week (question) — card 9

**On screen:** Would you lower the 0.70 cutoff, and what does a wrong update cost the shop?

**Spoken:** Here is a question for the chat. Jev said update at 0.68 and our guard held the write for Lucy. Would you lower the line? What does a wrong update cost the shop?

**Question for the chat:** Jev said update at 0.68 and our guard held the write for Lucy. Would you lower the guard to 0.65? What does a wrong update cost the shop?
**Model answer:** A lower cutoff lets more writes through and holds fewer for Lucy to review. A wrong update can cost a missed delivery, so the cutoff is a business choice about how many holds Lucy accepts.
**Why:** The recording shows the scores and what the code did at each one. It does not establish a measured safety guarantee. Retaining the previous wording helps investigate or repair a stored-text error, and no full rollback or reversal of downstream effects is shown.

### 02-takeaway — Last week (takeaway) — card 10

**On screen:** Our code applies a chosen cutoff and keeps prior wording when Jev suggests a change

**Spoken:** So that is the write decision. The store shape decides the questions we can answer. Jev advises the operation. Our code proceeds when its configured checks pass, not when it is sure the change is correct, and every update keeps the prior wording.

## Two questions that are not the same

*Question:* What does the assistant need to remember, and how will it store and find it?  
*Payoff:* Four roles of memory kept apart from the ways of storing them, so a table and a document can hold the same role.

### n01-roles — Two questions (cheat) — card 11

**On screen:** What the assistant must remember is one question, and how it stores and finds it is another

**Spoken:** Two questions get mixed up all the time, so let's pull them apart. The left column is about the roles information plays. What happened, what we concluded, what Lucy requires, and what is related to what. The right column is about how we keep and find it. Notice the table does not pair one role with one store. A rule can live in a SQL table. A delivery can be a JSON document. A conclusion can also be indexed so we can search it by meaning. Researchers call three of these roles episodic, semantic and procedural memory, and we use those names when they help. The seven examples we use today are choices for this demo. They are not seven exclusive types of memory.

**Rows:**
- What happened: deliveries and complaints | Timestamped records, in tables or documents
- What we concluded: a supplier's late count | A summary that names its source records and its as-of time
- What Lucy requires: the receiving rule | A rule with a start date and a version
- What relates or resembles: this complaint and that delivery | Links that we record, or a similarity search

### 01-event — Two questions (diagram) — card 12

**On screen:** Lucy's shop case holds a delivery, a complaint, a rule change and a later delivery, and the order matters

**Spoken:** This is the one case we use all day, so take a moment with it.

Boxes: Thu Oct 15 08:00: strawberries due (expected); Thu Oct 15 10:10: d5 arrives, 130 minutes late, 9.0 C, rule r1 limit 5 C, accepted. OBSERVED; Thu Oct 15 16:40: complaint c1 from Marta, cone melted before she got outside. OBSERVED; Fri Oct 16 08:05: d6 arrives, 5 minutes after due, on time, 3.5 C. OBSERVED; Fri Oct 16: rule r2 starts, limit 4 C, write arrival time on the slip. OBSERVED

Links: t1 to t2 (arrives late); t2 to t3 (same day); t3 to t4 (next morning); t3 to t5 (next day)

- Press 1: *The delivery d5 arrived 130 minutes late and warm* — Thursday morning. Spoken: Strawberries were due at eight and arrived at ten past ten, at 9.0 degrees Celsius, above rule r1's limit of 5.
- Press 2: *Marta's complaint is recorded later the same day* — Thursday afternoon. Spoken: The complaint says the cone melted before she got outside. It names no delivery.
- Press 3: *On Friday the rule changed and another delivery arrived on time* — Friday. Spoken: Rule r2 lowers the limit to 4 degrees and asks for the arrival time on the slip. Delivery d6 arrives five minutes after eight. Notice what we know and what we only suspect, and keep that in mind for the first question.

## Beat 1: Reconstruct Thursday

*Question:* What actually happened, and which parts of our story are observations?  
*Payoff:* A timeline that keeps the delivery, the complaint, the rule change and the later delivery apart.

### n1-predict — Prediction (question) — card 13

**On screen:** Which parts of Thursday's story did a record show us, and which parts did we add?

**Spoken:** Here is a story about Thursday. The strawberries were late. They were warm. Marta's cone melted because they were warm. The supplier is at fault. Which of these did a record show us, and which did we add ourselves? Put your sort in the chat. Then we check against the records.

**Question for the chat:** Which of these did a record show us, and which did we add ourselves?
**Model answer:** The records show d5's arrival, temperature and acceptance, and Marta's complaint reports a melted cone. They do not establish that the warm delivery caused the melt or that the supplier is at fault.
**Why:** Late, warm and accepted are recorded. That the warmth melted the cone, and that the supplier is at fault, have no record behind them.

### 02-log-code — Beat 1 (code) — card 14

**On screen:** An episode log keeps one record per happening, and the clock is part of the fact

**Spoken:** The records come first. An episode log records what happened and when. An episode is one thing that happened, such as a delivery or a complaint, kept as one record with a time.

- Press 1: *The shop clock is six hours behind UTC.* — The shop clock is UTC minus six. Spoken: The slip uses the shop clock, which is Mexico City time, six hours behind UTC. UTC is the shared world clock we use to compare times from different places.
- Press 2: *One function converts a slip time to UTC.* — One function does the conversion. Spoken: So we convert, and the conversion depends on the date and the time zone, not only on the clock.

Code file: `s01-five-stores.py`

### 02-log-out — Beat 1 (replay) — card 15

**On screen:** The key removes duplicate copies of the same record

**Spoken:** Here is what the log printed. Delivery d5 arrived at ten past ten on October 15, shop time, which is sixteen ten UTC. Marta's complaint, at forty past four, is twenty to eleven at night UTC.

- Press 0: *The slip time becomes a UTC time.* — 10:10 on the slip is 16:10 in UTC.
- Press 1: *Two copies of the same delivery record inflate the count, and the key leaves seven distinct records* — A key brings it back to seven. Spoken: The same delivery arrived in the feed twice, so there were eight records. A key is a label that picks out one record, and here the pair of the id and the kind of record picks out a duplicate. Keeping one copy leaves seven. We are not saying two real deliveries are one. We are removing a second copy of the same record.

### n1-slip — Beat 1 (diagram) — card 16

**On screen:** The log carries four slip fields and adds the event kind

**Spoken:** Here is delivery d5 as a slip, and here is the record the log keeps. Follow the colored boxes across.

Boxes: id: d5; supplier: Fresas MX; product: strawberry; expected: 2026-10-15 08:00; arrived: 2026-10-15 10:10 (shop time); temperature: 9.0 C; accepted: yes; note: Saturday needs strawberry; id: d5; kind: delivery (ADDED by the log, not on the slip); at: 2026-10-15 16:10Z; who: Fresas MX; temp: 9.0; Not in the log record: product, expected time, accepted flag, note

Links: s_id to l_id (same id); s_sup to l_who (supplier as written); s_arr to l_at (converted to UTC); s_temp to l_temp (same temperature); s_prod to gone (left behind) [dashed]; s_exp to gone (left behind) [dashed]; s_acc to gone (left behind) [dashed]; s_note to gone (left behind) [dashed]

- Press 1: *The slip for delivery d5 has eight fields* — The slip has eight fields. Spoken: Id, supplier as written, product, expected time, arrival time, temperature, accepted flag and a note.
- Press 2: *The log carries four slip fields and adds the event kind* — The log record contains five fields: four carried over and one added. Spoken: The id, the supplier as written, the arrival time in UTC and the temperature carry across. The log adds the kind, delivery.
- Press 3: *Without the expected time the log alone cannot say the delivery was 130 minutes late* — Four slip fields are not in the record. Spoken: The product, the expected time, the accepted flag and the note are not in the log record. We select four slip fields, convert the arrival time to UTC, and add the event kind. Four other slip fields are omitted, leaving a five-field log record. A record keeps the fields its format holds and nothing else.

### 02-rule-code — Beat 1 (code) — card 17

**On screen:** A new rule adds a row and keeps the old text, because the old rule explains old decisions

**Spoken:** The rules Lucy follows are the second kind of thing we remember. Here are two versions of one rule.

- Press 1: *A rule is a row with a start date.* — Each rule has a start date. Spoken: Rule r1 started on October 1 and rejects a delivery above five degrees. Rule r2 started on October 16 and rejects above four degrees and asks for the arrival time on the slip.
- Press 2: *The rule in force is the latest one starting on or before that day.* — Look up the rule for a day. Spoken: We keep both versions with their start dates, because last week's decisions were made under the old one. A table is one place to keep a versioned rule, and it is not the only one.

Code file: `s01-five-stores.py`

### n1-repair — Beat 1 (diagram) — card 18

**On screen:** A timeline keeps what we saw apart from what we inferred, and each inference names its evidence

**Spoken:** Now sort Thursday again, with the rules in front of us. The late delivery is recorded, 130 minutes after eight. The nine degrees is recorded. On that day the rule in force was r1, and r1 would have rejected this delivery. Lucy accepted it, and the note says she needed strawberries for Saturday. The complaint is recorded, and it says the cone melted before Marta got outside. It does not name a delivery. That the warm strawberries melted the cone is a plausible idea, and no record shows it. That the supplier is at fault is a conclusion we have not earned. The repair is a habit. Write the observation, write the inference, and next to each inference write the record that supports it, or write that none does.

Boxes: Thu Oct 15 08:00: strawberries due (expected); Thu Oct 15 10:10: d5 arrives, 130 minutes late, 9.0 C, rule r1 limit 5 C, accepted. OBSERVED; Thu Oct 15 16:40: complaint c1 from Marta, cone melted before she got outside. OBSERVED; Fri Oct 16 08:05: d6 arrives, 5 minutes after due, on time, 3.5 C. OBSERVED; Fri Oct 16: rule r2 starts, limit 4 C, write arrival time on the slip. OBSERVED; INFERRED, no record: the warm strawberries melted the cone. INFERRED, no record: the supplier is at fault

Links: t1 to t2 (arrives late); t2 to t3 (same day); t3 to t4 (next morning); t3 to t5 (next day); t2 to inf (a plausible idea, not a record) [dashed]; t3 to inf (a plausible idea, not a record) [dashed]

- Press 1: *No record shows that the delivery caused the melted cone* — Observed against inferred. Spoken: Every item with a record is observed. The cause of the melt and the supplier's fault are inferred, and no record supports them.

## Beat 2: Find the hidden supplier

*Question:* Are Fresas MX and Fresas del Norte two companies or one?  
*Payoff:* Two supplier cards merge under one id, the deliveries regroup, and the late count changes.

### n2-predict — Prediction (question) — card 19

**On screen:** If these two supplier names are one company, which deliveries belong to it and how many were late?

**Spoken:** First, the answer to the last check. The warm strawberries melting the cone, and the supplier being at fault, had no record behind them. Now a new puzzle. Two supplier names appear in the slips, Fresas del Norte and Fresas MX. If they are one company, which deliveries are its, and how many were late? Remember that late means more than 15 minutes after the expected time. Predict before we look.

**Question for the chat:** If they are one company, which deliveries are its, and how many were late?
**Model answer:** Four deliveries d1, d2, d5 and d6 belong to the one supplier, and two were late, d2 and d5.
**Why:** Under two names the count is one late delivery each. Under one id it is two, and the merge is an assumption we keep visible.

### 03-doc-write — Beat 2 (code) — card 20

**On screen:** This document contains an assumed complaint-to-delivery link

**Spoken:** Now the document store, made of plain JSON documents. JSON is a text format of names and values, and a document can hold other documents inside it, which is what nested means.

- Press 1: *This document nests the complaint under d5 as an assumption* — Marta's complaint is nested in d5 as an assumption, not a verified link. Spoken: In our delivery d5 the complaint sits inside the delivery's document. Notice that whoever built the document put it there. The complaint itself names no delivery. The shape is easy to write, and the trouble comes later.
- Press 2: *A small get function reads a field by its dotted path.* — The path walks into the nesting. Spoken: To read a field we follow a dotted path into the nesting.

Code file: `documents.py`

### 03-doc-find — Beat 2 (code) — card 21

**On screen:** Our document search matches the name exactly, so a supplier typed two ways is counted as two

**Spoken:** Reading is just as simple. We look for a value in one field of every document, here the supplier name. Our search compares the name exactly as typed.

- Press 1: *The two names are different strings, so an exact match never links them.* — One supplier looks like two. Spoken: A display name is what a person typed, and a supplier id would be one stable key for the company. We have no supplier id yet, so the same supplier typed two ways looks like two suppliers. Any store would have this problem without a shared id. Here it shows up in the documents.
- Press 2: *A phone number saved in one document stays in that document.* — Nothing updates the other documents. Spoken: Then we add a phone number to one document. Nothing updates the others.

Code file: `documents.py`

### 03-doc-out — Beat 2 (replay) — card 22

**On screen:** One supplier under two spellings counts as two in our document search

**Spoken:** These delivery slips are ones we made up for the class. Look at the two lists, one for each spelling. Fresas del Norte has d1, d2 and d6. Fresas MX has d5.

- Press 0: *The search finds three deliveries for Fresas del Norte and one for Fresas MX.* — One supplier now looks like two.
- Press 1: *The phone number is saved in only one of the supplier's documents.* — The other documents stay without it. Spoken: Now the last line. The phone number was saved on d1 only. So this example gives us no phone number to compare across the two names. One supplier under two names is the first trap, and an update that reached only one document is the second.

### n2-split — Beat 2 (diagram) — card 23

**On screen:** Two supplier names, one decision to treat them as one company, and the late count changes from one to two

**Spoken:** Here are the two supplier names with their deliveries side by side. What supports treating them as one company?

Boxes: Fresas del Norte: d1, d2, d6; Fresas MX: d5; Given: both supply strawberries, and the shop data says MX is Norte. Not given: a shared phone, address or tax number.; One supplier id: d1, d2, d5, d6; Late (more than 15 min): d2 and d5, so 2 of 4

Links: norte to evid (deliveries as written); mx to evid (deliveries as written); evid to one (we assume one company) [dashed]; one to count (recount)

- Press 1: *Two supplier labels: one company or two?* — Two supplier labels: one company or two? Spoken: Fresas del Norte has d1, d2 and d6. Fresas MX has d5. Under the two labels, each has one late delivery.
- Press 2: *The case gives a statement, not a phone number* — What the case gives us, and what it does not. Spoken: Both names supply strawberries and the shop data says they are the same. The example has no shared phone, address or tax number to compare.
- Press 3: *We assume one company, out loud* — We name the assumption. Spoken: A shared phone number would be a clue and not proof, and this case has none. The class case treats the two names as one company and keeps that assumption visible.
- Press 4: *Under one id the four deliveries show two late ones* — The count changes. Spoken: The one supplier has four deliveries. Two were late, d2 and d5.

### 05-one-id — Beat 2 (cheat) — card 24

**On screen:** A shared supplier id keeps one company's records together, and it does not fix the other failures

**Spoken:** Fresas MX and Fresas del Norte were one supplier typed two ways, so we gave both names one id. An id is a stable key that does not change when the spelling does. The merge rests on our assumption. If the two names turned out to be different companies, every number built on this id would be wrong, so we keep the evidence next to the merge. A shared id does not fix times, out of date summaries or missing links. Those come next. Half-finished writes are covered in the optional notebook section.

**Rows:**
- Log | Write the supplier id on every record
- SQL | Make the id the key of the suppliers table
- Documents | Keep the id beside the name in each document
- Graph | Keep one node for each id
- Vectors | Keep the id with every text you embed

## Beat 3: Challenge the confident summary

*Question:* Is "late two times in three" still true on Friday?  
*Payoff:* A summary that was right as of Thursday and the wrong thing to show after Friday's delivery.

### n3-predict — Prediction (question) — card 25

**On screen:** If Friday's delivery arrives on time, what happens to a summary saved on Thursday?

**Spoken:** First, the answer to the last check. The merge assumed the two names are one company. An independently checked supplier record that distinguishes the two would challenge it, and no single clue settles it. Now, on Thursday the helper saved a summary: Fresas del Norte was late 2 of 3. On Friday morning delivery d6 arrives five minutes after eight. Predict. What should the summary say now, and what should happen to the one that was saved?

**Question for the chat:** What should the summary say now, and what should happen to the one that was saved?
**Model answer:** The summary should say 2 late of 4, as of Friday, and the one saved on Thursday should be marked out of date.
**Why:** The Thursday summary stays a true record of Thursday. It is the wrong thing to show for a Friday question, so a newer record flags it for recalculation.

### 02-fact-code — Beat 3 (code) — card 26

**On screen:** A derived fact must say which records and which cutoff produced it

**Spoken:** A summary is the second role, what we concluded. A semantic fact is a statement we calculate from many records, such as how many deliveries were late, and no single record says it. This is the demo's way of deriving one, not the definition of every semantic memory.

- Press 1: *The function counts late deliveries for one supplier.* — Late means more than fifteen minutes. Spoken: The helper's fact already used the merged supplier, so it counted d1, d2 and d5. It carries what was counted, the supplier, the cutoff date and who made it.
- Press 2: *The fact stores its own date and author.* — The fact keeps its date. Spoken: The cutoff says which records were counted. It does not promise the fact is still fresh. We come back to that in a moment.

Code file: `s01-five-stores.py`

### 04-stale — Beat 3 (replay) — card 27

**On screen:** Thursday's summary is out of date for Friday after delivery d6

**Spoken:** Late means more than 15 minutes after the expected time. On Thursday evening the helper stored that Fresas del Norte was late 2 of 3. That was right then.

- Press 0: *The stored fact says two late out of three, as of Thursday.* — Derived on Thursday.
- Press 1: *The log says two late out of four, as of Friday.* — The log moved on. Spoken: On Friday morning delivery d6 arrived five minutes after eight, which is on time. Recounting from the records gives 2 late of 4, as of Friday, October 16. Nobody updated the saved summary. So the Thursday result is still a true record of what we knew on Thursday. It is out of date as the answer to a Friday question.

### n3-stale — Beat 3 (diagram) — card 28

**On screen:** The saved card still says 2 of 3 as of Thursday, and the history now says 2 of 4

**Spoken:** Watch the history on the right gain a row.

Boxes: Saved summary: 2 late of 3, as of 2026-10-15, by helper; History as of Thursday, October 15: d1 (Oct 6), d2 (Oct 8), d5 (Oct 15); d6 arrives Friday, October 16, 08:05: on time (5 minutes); History on Friday, October 16: d1, d2, d5 and d6; From the records now: 2 late of 4, as of 2026-10-16; The saved card, shown on Friday as today's number, is out of date

Links: d6 to hist2 (adds a fourth record); hist to hist2 (same records, plus d6); hist2 to now (recount); saved to stale (if shown on Friday) [dashed]

- Press 1: *On Thursday the saved summary was right* — A summary saved on Thursday. Spoken: Two late deliveries of three, as of October 15.
- Press 2: *On Friday, d6 arrives on time and joins the history* — Friday morning brings a new delivery. Spoken: Five minutes after eight is within 15 minutes, so d6 is on time. The history now has four records.
- Press 3: *The history says 2 of 4 and the saved card still says 2 of 3* — The records change and the card does not. Spoken: The old summary stays true as a record of Thursday. Using it on Friday as today's number is the error.

### n3-repair — Repair (takeaway) — card 29

**On screen:** A summary names its source records and its as-of time, and a newer record flags it for recalculation

**Spoken:** Here is the repair we propose. Every summary carries its as-of time and says which records it counted. When a newer record arrives in the same supplier and time scope, the summary is flagged as out of date and recalculated. Our demo shows the detection, the stored 2 of 3 against the derived 2 of 4, and it prints stale true. The recalculation and a new saved version are the proposed fix. They are not something the demo recorded. And we always ask of a number, as of when.

## Beat 4: Trace the complaint

*Question:* Does Marta's complaint implicate Thursday's delivery?  
*Payoff:* A path that stops at a missing link instead of completing by magic.

### n4-predict — Prediction (question) — card 30

**On screen:** What is the one link we need before we can say the complaint belongs to Thursday's delivery?

**Spoken:** First, the answer to the last check. The Thursday summary was never wrong. It became the wrong thing to show on Friday morning, when d6 arrived. Now Marta's complaint. It names a product, strawberry, and a time, but no delivery. Which one fact would let us say it belongs to Thursday's delivery? Predict what is missing.

**Question for the chat:** Which one fact would let us say it belongs to Thursday's delivery?
**Model answer:** A checked complaint record or a verified note that identifies the delivery would support the link. Until then the link stays unknown.
**Why:** A checked complaint record or a verified note that identifies the delivery would support the link. Until then the link stays unknown.

### 02-sql-code — Beat 4 (code) — card 31

**On screen:** Our schema determines which relationships the SQL query can use

**Spoken:** First we keep the records in tables. SQL is the language we use to ask questions of tables, and SQLite is the small database engine that comes with Python, which we use through Python's sqlite3 module.

- Press 1: *Three tables hold suppliers, deliveries and complaints.* — Three tables, fixed columns. Spoken: Three tables hold the suppliers, the deliveries and the complaints. The schema names the tables and columns we decided to store. The schema contains only the fields we chose to store.
- Press 2: *The complaint names no delivery* — The complaint names no delivery. Spoken: A join combines rows of two tables by a shared key. The complaint goes in with no delivery id, because the slip never said which delivery it was about.

Code file: `s01-five-stores.py`

### 02-sql-out — Beat 4 (replay) — card 32

**On screen:** Our query counts rows but the schema has no complaint-to-delivery link

**Spoken:** Now we ask SQL which suppliers were late. SQL returns Fresas del Norte 2 and Lacteos Sur 1, and those counts follow from the rows we stored, with the supplier names already merged by our alias table.

- Press 0: *SQL counts two late deliveries for Fresas del Norte.* — The totals follow from the stored rows.
- Press 1: *The complaint joins to no delivery at all.* — Zero rows join the complaint. Spoken: The complaint is the problem. When we try to join the complaint to a delivery, we get zero rows. Our schema has nothing that links complaint c1 to any delivery, and SQL cannot guess it from these rows. That is a gap in how we modeled the shop, not a flaw in SQL.

### 03-graph-write — Beat 4 (code) — card 33

**On screen:** A graph keeps suppliers, deliveries, products and complaints as nodes joined by typed edges

**Spoken:** Next is a graph. A node is a thing, here a supplier, a delivery, a product or a complaint. An edge is a stored relationship between two things, and typed means we name which kind of relationship it is.

- Press 1: *Deliveries, suppliers and products are nodes, and typed edges link them.* — A complaint links to a product. Spoken: We use NetworkX, a Python library, to build and query this small graph. The library does not create the links for us.
- Press 2: *Fourteen nodes and thirteen edges represent these case records* — The library does the counting. Spoken: Our graph has 14 nodes and 13 edges, and we wrote the edges.

Code file: `graph.py`

### 03-graph-fix — Beat 4 (code) — card 34

**On screen:** Two rules patch the graph, one that merges the supplier names and one that proposes a link by date

**Spoken:** The graph has two traps. It holds four supplier nodes, because Fresas MX and Fresas del Norte are separate nodes, and the complaint is about a product, not a delivery.

- Press 1: *Entity resolution merges Fresas MX into Fresas del Norte.* — One supplier becomes one node. Spoken: One rule merges the two supplier names, which leaves three supplier nodes.
- Press 2: *The date rule proposes a complaint-to-delivery link* — The new edge is typed same_day. Spoken: The other proposes a link from the complaint to a delivery of the same product on the same day. A date-based link is a guess, unless the case gives evidence that settles it. So we mark it as proposed, not recorded.

Code file: `graph.py`

### 03-graph-out — Beat 4 (replay) — card 35

**On screen:** A graph query is only as reliable as the links we stored

**Spoken:** Here are three walks from the complaint to a supplier. A walk follows the links one step at a time. The first goes from the complaint to the product strawberry, to delivery d5, to Fresas MX.

- Press 0: *The first walk ends at Fresas MX through delivery d5.* — The alias still stands as its own node.
- Press 1: *After the merge the walk goes through d1, an on-time delivery from October 6.* — The complaint only knows the product. Spoken: The second goes from the complaint to strawberry, to delivery d1, to Fresas del Norte. The product links to four deliveries, so going through the product alone cannot say which delivery the complaint is about.
- Press 2: *This path follows the proposed date link, not a verified relationship* — The path depends on a proposed link. Spoken: The third walk goes from the complaint straight to d5 and then to Fresas del Norte, and it exists only because of the date rule we added. Ask of each link whether it was recorded or only proposed.

### n4-graph — Beat 4 (diagram) — card 36

**On screen:** The path from the complaint to the supplier stops at a link that was proposed, not recorded

**Spoken:** Follow the walk from Marta's complaint.

Boxes: Complaint c1 (Marta, Oct 15); Product: strawberry; Delivery d5 (Oct 15); Delivery d1 (Oct 6); Supplier Fresas MX; Supplier Fresas del Norte; Legend: solid line = recorded link. Dashed line = proposed or assumed.; STOP: no recorded link from the complaint to any delivery

Links: c1 to straw (about product); straw to d5 (product of); straw to d1 (product of); d5 to mx (supplied by); d1 to norte (supplied by); c1 to d5 (proposed: same day, same product) [dashed]; mx to norte (assumed: same company) [dashed]; c1 to stop (the walk stops here) [dashed]

- Press 1: *The complaint is about a product, not a delivery* — The complaint names a product. Spoken: Solid lines are recorded links. The complaint links to strawberry.
- Press 2: *Going through the product cannot say which delivery* — The product links to several deliveries. Spoken: Strawberry links to d1, d2, d5 and d6. Two are shown.
- Press 3: *The link from the complaint to d5 is proposed, not recorded* — A date rule proposes a link. Spoken: Both happened on the same day for the same product. That is a guess until a record settles it.
- Press 4: *The merge of the two supplier names is dashed too* — Merging suppliers is an assumption. Spoken: We treat Fresas MX and Fresas del Norte as one company. The legend says dashed means proposed or assumed. The graph is honest when it shows which links it knows and which it guessed.

### n4-repair — Repair (takeaway) — card 37

**On screen:** A link between a complaint and a delivery needs evidence, or the answer says it is unknown

**Spoken:** The repair is a question, not a patch. What would settle the link? A checked complaint record that names the delivery would support the link. So would a verified note from the person who took the complaint. A shared date and product only suggests it, and other deliveries of the same product could fit just as well. Until then the assistant should say the complaint may relate to Thursday's delivery and that nothing recorded shows it.

## Beat 5: Retrieve a similar experience

*Question:* Has anyone described something like this before?  
*Payoff:* Similarity results beside the exact records, and a clear view of which one counts.

### n5-predict — Prediction (question) — card 38

**On screen:** If we search by meaning for the Saturday question, will the passages we get back tell us whom to call?

**Spoken:** First, the answer to the last check. The line from the complaint to delivery d5 is only a guess, and a checked record that names the delivery would support it. Now one last way of finding things, searching by meaning. Predict. Will the passages that come back tell us whom to call before Saturday?

**Question for the chat:** Will the passages that come back tell us whom to call before Saturday?
**Model answer:** No. The passages come back by resemblance, and a resemblance does not say whom to call.
**Why:** The search returns the passages nearest to the question. Counting late deliveries is a separate, exact operation over the records.

### 03-vec-read — Beat 5 (code) — card 39

**On screen:** A vector store turns each sentence into numbers, and a question becomes numbers too

**Spoken:** Here is the similarity search.

- Press 1: *One embedding call turns nine sentences into nine lists of 1536 numbers.* — The sentences are the notes, the complaint and the rules. Spoken: An embedding is a list of numbers made from a piece of text, and our embedding model makes 1536 numbers for each of nine texts from the shop.
- Press 2: *Cosine similarity ranks the texts, and the highest-scoring matches are returned* — We ask for the cone that melted. Spoken: The question becomes numbers by the same model, and we rank the stored texts by how close their numbers are to the question's. Close means similar in the model's sense. It does not mean correct, and the numbers are not a perfect copy of the meaning.

Code file: `vectors.py`

### 03-vec-out — Beat 5 (replay) — card 40

**On screen:** Similarity search finds the melted cone by meaning but gives no count

**Spoken:** Here are three questions, and the three best passages and scores for each. The first asks about the cone that melted. The best match is Marta's complaint, at 0.66, which is what a similarity search is good at.

- Press 0: *The melted cone question finds Marta's complaint first, at 0.66.* — Meaning matched with almost no shared words.
- Press 1: *Asked who was late on Thursday, the store puts Lacteos Sur cream first and the Thursday delivery third.* — Similar is not the same. Spoken: The second asks which supplier was late on Thursday. Its top passage, at 0.42, is Lacteos Sur's cream arriving 80 minutes late, and the Thursday strawberries from Fresas MX, 130 minutes late, rank third.
- Press 2: *Asked how many times Fresas del Norte was late, it returns three sentences and no count.* — A count needs an explicit counting operation over the relevant records Spoken: The third asks how many times Fresas del Norte was late. It returns two Fresas del Norte notes and the Fresas MX note, and no total. Similarity retrieval alone does not establish an exhaustive count. Counting needs an operation over the relevant records.

### 04-vector — Beat 5 (replay) — card 41

**On screen:** The retrieved passages do not support the Lacteos Sur advice

**Spoken:** The search has no count to give. It returns the passages nearest to the Saturday question. Here is what it returned. The first is that Lacteos Sur's cream arrived 80 minutes late.

- Press 0: *The nearest sentence to the question is about cream from Lacteos Sur.* — It ranks Lacteos Sur cream first.
- Press 1: *The second nearest is a rule, and the Fresas MX sentence didn't make the top two.* — The sentence about Fresas MX is missing. Spoken: The second is rule r2. Look at what they say, and then at what an assistant would do with them. The cream arrived late on October 13, and Saturday needs strawberry. A match is not a recommendation, and the step that turned one into the other is where this goes wrong.

### n5-results — Beat 5 (cheat) — card 42

**On screen:** For "which supplier was late on Thursday?" the top passage is Lacteos Sur's cream, and the records for Thursday show delivery d5

**Spoken:** Here are the passages the search returned for the question about Thursday, with their scores, and next to them the exact records. The Thursday question has an exact answer in two records. The log window identifies d5 on October 15, recorded as Fresas MX. The original delivery slip gives expected 08:00 and actual 10:10, which establishes 130 minutes late. The search ranked that note third. Its top passage is about cream on October 13. Below that is a different question, how many late deliveries each supplier has in the whole history, and that is the question that matters for whom to call. The counts there are two for Fresas del Norte, one for Lacteos Sur and none for Hielos Pacifico. The passages show resemblance. The records give the answer.

**Rows:**
- Query | Which supplier was late on Thursday, October 15?
- Returned by meaning, three scored passages | 0.42 Lacteos Sur cream arrived 80 minutes... | 0.39 Fresas del Norte strawberries arrive... | 0.38 Fresas MX strawberries arrived 130 m...
- Exact records for Thursday | The log window identifies d5 on October 15, recorded as Fresas MX. The original slip gives expected 08:00 and actual 10:10, which is 130 minutes late.
- All-history late totals, a different query | Fresas del Norte 2, Lacteos Sur 1, Hielos Pacifico 0
- Which one answers the Thursday question? | The records, not the passages. The passages only resemble the question.

### n5-repair — Repair (takeaway) — card 43

**On screen:** Similarity finds what resembles the question, and an exact operation over the records counts

**Spoken:** The repair is to use each tool for its job. Use similarity to find passages that look relevant. Use an exact query to count. This is a limit of the similarity reader we built. Other vector tools can filter and count, and what matters is that counting is a separate operation. A good assistant does both and says which answer came from which tool.

## Beat 6: Advise Lucy

*Question:* Whom should Lucy call, and what should she ask?  
*Payoff:* A recommendation with evidence and limits, and a clear picture of what the Jev demo does.

### n6-predict — Prediction (question) — card 44

**On screen:** Before we see the evidence, whom would you call first about Saturday's strawberries, and what could you responsibly tell Lucy?

**Spoken:** First, the answer to the last check. The exact records counted, and the similarity search only resembled the question. Now the last beat. Before the outputs appear, write down two things in the chat. Whom would you tell Lucy to call first about Saturday's strawberry delivery? And what could you responsibly say about why, and what could you not say? Keep your answer. We compare it with the evidence in a moment.

**Question for the chat:** Whom would you tell Lucy to call first about Saturday's strawberry delivery? And what could you responsibly say about why, and what could you not say?
**Model answer:** Call Fresas del Norte first, and ask what happened to the Thursday delivery. The records show two late deliveries of four for that supplier, counting both spellings, if the two names are one company. They do not show that the delivery caused the melted cone.
**Why:** A responsible answer says what the records show, what is assumed (the merge), what is proposed (the complaint-to-delivery link) and what is unknown (the cause).

### 04-answers — Beat 6 (replay) — card 45

**On screen:** Our document query splits one supplier's late count across two names

**Spoken:** Now the evidence for the question you just answered. Which supplier has the most late deliveries on record, where late means more than 15 minutes after the expected time? Every reader answers it.

- Press 0: *The log, the fact and the rule each hold a piece of the answer.* — The fact names Fresas del Norte.
- Press 1: *SQL counts two late deliveries for Fresas del Norte and one for Lacteos Sur.* — SQL gives an exact count. Spoken: SQL says Fresas del Norte 2 and Lacteos Sur 1.
- Press 2: *The documents report each late supplier at one, because Fresas MX is another name.* — Two names split one supplier. Spoken: The document search says Fresas MX 1, Fresas del Norte 1, Lacteos Sur 1 and Hielos Pacifico 0, so it splits one supplier's two late deliveries across two spellings.
- Press 3: *The graph agrees with SQL because its two supplier names were merged.* — One node, two late deliveries. Spoken: The graph says the same. Go back to your prediction and to your first list in the chat. Which of your checks would have caught this?

### n6-assemble — Beat 6 (cheat) — card 46

**On screen:** A recommendation links each claim to the record that supports it, or says there is none

**Spoken:** Now assemble the advice. Each line is one claim, the record that supports it, and a status. Fresas del Norte, counted across both spellings, was late two times in four. That is recorded, given the merge, and the merge is an assumption we named. Lacteos Sur was late once, on cream, not strawberries. That Thursday's delivery caused the melted cone is unknown, and so is whether the complaint belongs to d5. So the advice is to call Fresas del Norte first, to ask what happened to the Thursday strawberry delivery, and to say plainly what we do not know. Notice the limit. These are counts of late deliveries, and Lacteos Sur's late delivery was cream, a different product. Two late events against one is a reason to ask Fresas del Norte first. It is not a verdict on which supplier is more reliable to buy from.

**Rows:**
- Fresas del Norte had 2 late of 4, counting both spellings | Supporting records: d1, d2, d5, d6 and the 15 minute rule. Status: recorded, given the merge
- Fresas MX and Fresas del Norte are one company | Supporting record: the shop data's alias and the same product. Status: assumed
- Lacteos Sur had 1 late delivery | Supporting record: d3, cream, 80 minutes late on Oct 13. Status: recorded
- Thursday's delivery caused Marta's melted cone | Supporting record: none. Status: unknown
- Marta's complaint belongs to d5 | Supporting record: same day and product only. Status: proposed, not recorded

### 05-jev-question — Beat 6 (code) — card 47

**On screen:** Jev scores seven demo routing labels

**Spoken:** Now the automation. In this demo the assistant asks Jev where each new statement should be kept. Jev is a model that answers a structured request.

- Press 1: *Each demo routing label gets one line that says what it is good for.* — Seven labels, seven criteria. Spoken: The request has a fixed list of seven labels, one criterion for each, and Jev returns one probability for each label.
- Press 2: *The question is one Choice, and its criteria are the labels.* — Jev spreads its probability over the labels. Spoken: Three of the seven are role names, episodic, semantic and procedural, and four are ways to store, SQL, documents, graph and vectors, so call them the demo's routing labels. Notice that this demo only prints a selection. It does not write the item to any store and it does not contact Lucy.

Code file: `s04-jev-and-agent.py`

### 05-jev-answers — Beat 6 (replay) — card 48

**On screen:** The weakest of six recorded routing choices scored 0.71, above the 0.70 line

**Spoken:** We sent Jev six statements that we wrote for the class, one call each, and this card shows the six recorded replies. The weakest was the first, the statement that Fresas MX and Fresas del Norte are the same supplier, where Jev put the graph at 0.71 and the semantic label at 0.29.

- Press 0: *Jev advised the graph for the supplier with two names at 0.71.* — The closest call was the graph at 0.71.
- Press 1: *Jev advised a demo routing label for the other five facts at 0.88 or more.* — Five facts, four demo routing labels, all at 0.88 or more. Spoken: The other five were between 0.88 and 1.00. Treat these numbers as scores our code compares with a threshold. They are not a measured 71 percent chance of being right.

### 05-decide — Beat 6 (code) — card 49

**On screen:** A 0.70 threshold accepts all six recorded choices, and a 0.75 threshold would hold one for Lucy

**Spoken:** Jev gives a score, but our code owns the threshold, which is the lowest score we accept.

- Press 1: *Our code takes the top demo routing label only when it reaches the line.* — Below the line, the answer is ask Lucy. Spoken: The function takes the store with the highest probability. It returns that store only when the probability reaches the line. In this demo the function prints "ask Lucy". It does not store the item and does not contact her.
- Press 2: *At a 0.70 line every fact gets a routing choice, and at 0.75 the first waits for Lucy.* — A higher line holds the first fact. Spoken: At 0.70 all six choices clear it, because the lowest was 0.71. At 0.75 only the first statement, the supplier names, would wait for Lucy to decide. These thresholds are examples we set.

Code file: `s04-jev-and-agent.py`

### 05-agent — Beat 6 (code) — card 50

**On screen:** The agent is one request with a model, instructions and one records tool

**Spoken:** Last, a hosted agent answers Lucy's question. This is a separate request from the one we sent Jev. An agent is a model that can ask our code to run a tool.

- Press 1: *The records tool is a plain JSON spec that names three stores.* — One tool, three stores to ask. Spoken: This agent runs in a hosted session and has one tool, called records.
- Press 2: *The request names the model, the instructions and the tool.* — The model is gpt-6-astra. Spoken: The model asks, our own function runs the reads against the stores we chose, and the model writes an answer from what comes back.

Code file: `s04-jev-and-agent.py`

### 05-answer — Beat 6 (replay) — card 51

**On screen:** The session named Fresas del Norte and flagged the documents

**Spoken:** The saved output prints the agent's final answer first, and the later presses show the requests behind it. It tells Lucy to call Fresas del Norte, because the SQL and graph records show two late deliveries against one for Lacteos Sur. It also says the document records show only one for Fresas del Norte and list Fresas MX separately, so the records need reconciliation.

- Press 0: *The session names Fresas del Norte as the supplier to call.* — Two late deliveries in SQL and in the graph.
- Press 1: *The session asked our code for sql, graph and document in turn.* — Three calls to the records function. Spoken: The real order was different. Lucy's question goes in. The agent asks our code for records three times, from SQL, from the graph and from the documents. Our readers return counts, and the agent writes its answer from them. Check it against the card you just assembled. Does it say what is recorded and what is unknown? This shows one recorded answer, not proof that every claim in an agent's answer is right.

### n6-exercise — Exercise (question) — card 52

**On screen:** Fictional exercise: a new delivery arrives and a complaint comes in with no delivery id, so what do we store and what do we tell Lucy?

**Spoken:** Here is your exercise, and it is the proof that you learned something. This is a fictional exercise. We made it up, and nothing here is a saved result. A new delivery arrives. A complaint comes in, and it has no delivery id. In the chat, answer four things. What gets stored? Which summary becomes out of date? Which relationship stays unknown? And what may the assistant responsibly tell Lucy? A strong answer names the records, the as-of time, the missing link and the limit on the advice.

**Question for the chat:** Fictional exercise: a new delivery arrives and a complaint comes in with no delivery id, so what do we store and what do we tell Lucy?
**Model answer:** Store the delivery and the complaint as new records with their times. If the new delivery falls within a summary's supplier and time scope, update that summary and give it a new as-of time. Leave the complaint-to-delivery link unknown, ask for a checked record that names the delivery, and tell Lucy what the records show and what they cannot show.
**Why:** A strong answer names the records, the as-of time, the missing link and the limit on the advice.

### n6-recommend — Beat 6 (cheat) — card 53

**On screen:** The last answer is a recommendation Lucy can defend, with its evidence and its unresolved questions visible

**Spoken:** Here is one good answer to the exercise. Store the delivery and the complaint as new records with their times. If the new delivery falls within a summary's supplier and time scope, that summary needs updating, so flag it and recalculate it with a new as-of time. Leave the complaint-to-delivery link unknown, and ask for a delivery id. Tell Lucy what the records show, say what they cannot show, and name who could settle the rest. Now look back at your first list, the checks you wrote before we began. How many did we run today? Answers in the chat.

**Rows:**
- Store | The delivery and the complaint, as new records with their times
- Mark | Update only a summary whose supplier and time scope includes the new delivery
- Leave unknown | The link from the complaint to a delivery, and ask for a delivery id
- Tell Lucy | What the records show, what they cannot show, and who could settle the rest

### 05-laptop — Beat 6 (cheat) — card 54

**On screen:** A student can replay the saved class results on a laptop without a key

**Spoken:** The stores and local readers run on a laptop. The notebook includes saved embeddings, Jev answers and the hosted agent's result, so those examples replay without a key. Recording new embedding, Jev or agent results needs the matching remote service and credentials. There are two Colab notebooks, part 1 builds the stores and part 2 asks the questions. The first cell installs three pinned packages, typesafe-sdk 0.7.5, openai 3.35.1 and networkx 3.6.1, and unpacks the saved runs. Run them in Colab with a Google account, or locally with Python 3 and the same three pins.

**Rows:**
- Log and fact | A Python list
- SQL | sqlite3, in the standard library
- Documents | JSON and a small path helper
- Graph | NetworkX 3.6.1
- Vectors | Plain Python cosine on the embeddings
- Live calls | New embeddings and agent sessions need OpenAI access, and new Jev answers need Jev access

### 05-takeaway — Beat 6 (takeaway) — card 55

**On screen:** Lucy's assistant went wrong where its memory lacked an id, an as-of time, a link and a count, and more storage would not have fixed that

**Spoken:** So here is the day in one breath. The assistant remembered everything and still advised wrongly, because remembering is not enough. It needs one id for one supplier, an as-of time on every summary, links that say whether they were recorded or guessed, and an exact count where a count is needed. The roles come from the problem, and the stores are ways to keep and find them. Last check, for you at home. Which function asks Jev, which one starts the hosted session, and what happens below the threshold? The function ask asks Jev, the function lucy_session starts the hosted session, and below the threshold the demo prints a decision to ask Lucy.

## Close

### 99-end — Recap (cheat) — card 56

**On screen:** Next time two agents share a shop, and we decide what a helper may remember

**Spoken:** That is where we stop today. Next time two agents share a shop. We decide what a helper may remember and what has to stay private.

**Rows:**
- Today | One shop case: what the assistant must remember, where its memory went wrong, and advice Lucy can defend.
- Next | Two agents share a shop, and we decide what a helper may remember and what stays private.

### 05-community — Join us (cta) — card 57

**On screen:** Post your answer to one of today's questions in the community.

**Spoken:** If you want to, post it in the community. Tell us which question you picked and what you answered.

### 05-outro — See you next time (outro) — card 58

**On screen:** See you at the next class

**Footer:** Next time: what a helper may remember and what stays private

**Spoken:** Okay, that's it for today, so thank you all for coming. Next time two agents share a shop, and we decide what a helper may remember.

**Rows:**
- profrod.ai/book
- profrod.ai/community

