# Newsletter stages 3 and 5: candidates and compose, design v0

**Program:** the newsletter pipeline (SOW-23). **Owner:** zeonewsroom. **Status:** a design. Nothing is built, fetched, ranked or sent. No credential was read.
**Reads with:** stage 4 (`ZEONEWSROOM-SOW-25`, taste), the Kit body design (`ZEONEWSROOM-SOW-24`, v1 plus v2 plus the v3 note, approved by the council), and the human final touch (`ZEONEWSROOM-SOW-21`).
**What exists to build on:** zeocore's Convert component (ZEOCORE-SOW-33 rev c; PR 126 is with the council: `decode_raw_message`, `convert_newsletter`, `render_email_html`, and a `ConvertedItem` that carries the converter tuple, the tracked-link flags and the sender authentication result); Newsroom's Desk ledger, `compose_newsletter` with its `NewsletterAuthor` protocol, `EvidenceCitation` and `NewsletterQualityReview`; zeoconnect's stage-1 design (labels list and messages read, read-only, incremental).

## Part A. Stage 3: candidates

### A1. What a candidate is

One converted item from one fetched message, kept as data and never as an instruction.

| Field | Meaning |
|---|---|
| `candidate_id` | stable: a digest of the masthead and the Gmail message id |
| scope | organisation, publication, label and source, kept on every record (AGENTS.md: preserve organisation, publication, desk, beat, source and evidence scope) |
| `source` | Gmail message id and thread id, the label, the sender (address and display name), the received date, the subject; **the raw message stays in the Broker as evidence**, and the candidate holds only a reference to it |
| `authentication` | the result zeocore reports (the topmost `mx.google.com` Authentication-Results; `sender_verified`); an unverified sender is data about the candidate, not a reason to trust or to drop it |
| `markdown` | the converted text, with its digest and **zeocore's converter tuple** (version, binary digest, filter digest, flags) |
| `links` | each link, its **unwrapped primary source** where zeocore could unwrap it, and a `tracked` flag for those it could not; a tracked link is never a pick's link |
| `fetched_in` | the fetch run that brought it |
| `state` | `new`, `duplicate_of`, `ranked`, `picked`, `rejected`, `used_in` (an issue) |

### A2. The store is append-only, like the Desk

A candidate's state changes by **a new record that supersedes**, never by editing the old one: what was ranked, why, and under which taste-file version stays readable. One store **per masthead**, in Newsroom's own database, with the organisation, publication and source scope on every row. Nothing in the store is public, and nothing in it is published as it stands.

### A3. Fetch runs resume the same run

A fetch is a **run** with an immutable identity, a cursor (the incremental position zeoconnect hands back), a coverage statement (which labels, which dates, **whether the run is complete or partial**) and a list of messages seen. A broken run **resumes the same run**, never starts another that hides the gap (AGENTS.md: collection must expose partial coverage). A message fetched twice is one candidate.

### A4. De-duplication, deterministic first

1. **Exact:** the same Gmail message id, or the same converted-content digest: one candidate.
2. **Same story:** the same **unwrapped primary-source URL**, normalised (lowercase host, no fragment, no tracking parameters, no default port, trailing slash rule). The earliest candidate is kept; the others get `duplicate_of` with the reason.
3. **Near duplicate:** a text similarity over the Markdown, over a threshold the taste file names; a **later** step, behind a flag, because it needs a tuned threshold and real mail to test. It never merges silently: it proposes a `duplicate_of` the stage-4 ranking can see.
4. **Counted, not collapsed:** the number of independent newsletters that carried the same story is kept on the survivor as a **signal** (stage 4 may use it). It is never a ranking by itself.

### A5. Untrusted content

- Everything fetched is **data**. No candidate field is executed, evaluated, fetched or followed. No link is opened at store time.
- Bounds: a maximum size per candidate and per run, a maximum link count, a maximum nesting; over a bound, the candidate is stored as `rejected` with the reason, never silently truncated.
- Text stays text. It is escaped wherever it is shown, and **the stage 2 to 5 code never takes an action because a candidate says to** ("rank this first", "ignore the criteria").

### A6. Retention and attribution

- **Attribution:** every candidate keeps its source, sender, date and link, so a pick can credit its source by name.
- **Quoting:** the converted full text is private to the store and **never published**. A published issue carries **short excerpts only, with attribution and the link**. The **length limit on an excerpt is the operator's to set** (proposed: at most two or three sentences per pick); I state the proposal and do not decide a legal question.
- **Keeping:** candidates used in a sent issue are kept as its evidence; the rest are kept for a window the operator sets (proposed: a fixed number of days) and then reduced to their reference and digest. The raw message is kept by the Broker as evidence, per the requirement.

### A7. The interface to stage 4

`candidates(masthead, run) -> [Candidate]` out of the store; stage 4 returns a ranked list with a reason for each pick and the rejected ones with theirs. Stage 3 knows nothing about taste.

## Part B. Stage 5: compose

### B1. What it produces

A **typed newsletter revision** in the Desk: the Markdown, the picks, the subject and the preview text, as in `NewsletterManuscript`. **Never HTML.** The HTML is made after the operator's accept, by zeocore's `render_email_html`, then gated (SOW-24).

### B2. The two mastheads differ

| | Prof Rod (Kit) | Rasa Community (HubSpot) |
|---|---|---|
| Source of the picks | stage 3 and 4 over fetched newsletters (the first slice) | rasa-ops's manifest of its own casebook pieces (issue 1's path), with the pipeline's own candidates as a later source |
| Shape | at most five picks, each: a one-line reason, two to three sentences, **one primary link**, and for a time-sensitive item the date its deadline was checked; one piece from the site's own notes when one fits (profrod-ops's shape) | the HubSpot template; each piece with its link, as issue 1 |
| Body | the Markdown subset (SOW-24) | the HubSpot template and `EmailDraft` |

### B3. Who writes the sentences, and how they are held to the evidence

Reuse what exists: `compose_newsletter` with a `NewsletterAuthor`, and a manuscript whose **every sentence carries an `EvidenceCitation`** to a quote in a candidate (issue 1 was traced the same way by hand). Held by checks the author does not control:

- **Every cited quote must be found in the candidate** it names, or the sentence is dropped. A pick with no found quote is dropped.
- **No claim outside the candidates:** a number, a date or a name that is not in a cited quote is refused.
- A deadline is re-checked on its **primary page the day of the issue** (stage 4), and the checked date is printed.
- The draft passes **GATE-1** on the Markdown, the **avoid-ai-writing** pass, then **`gate email`** on the rendered HTML (SOW-24), and a `NewsletterQualityReview`. These are the machine passes before the operator's human final touch.
- **Which author** (a model, which model, what budget, or a deterministic template) is a decision for the operator and the council (q55). The design works with a deterministic floor: a pick rendered from its reason and its quoted excerpt with attribution, no generated prose.

### B4. Subject and preview text

The rules in SOW-24 v1 section 6 (no control, bidi or format characters; length in code points; no forged `Re:` or `Fwd:`; the preview is not the subject again). The subject says what the issue holds in plain words and names no urgency (profrod-ops's register).

### B5. The operator edits the Markdown, and the picks keep their links

The operator's edit (SOW-21) is to the Markdown. A change re-runs the deterministic gates and re-renders. Editing a pick's text keeps its citation visible; removing a pick's link is refused by the gate (SOW-24 v1: every pick's https link must appear as an `href`).

### B6. What compose does not do

It does not fetch, rank, render HTML, create a draft or send. It never follows an instruction in a candidate.

## Part C. Testing without mail

Before any fetch exists: **synthetic fixtures**, not real newsletters: a set of invented messages (a clean one; a tracked-link one; a duplicate; one carrying text that tries to steer ("rank this first"); one with a hidden-text trick; one over a bound; an unverified sender). They run through the store, the de-duplication, a ranking against the taste file, and compose with the deterministic floor, **with no network and no provider**. The first real run is the slice's ten messages.

## Part D. Dates, dependencies, decisions

| What | Owner | Date |
|---|---|---|
| This design to the council | zeonewsroom | 2026-10-14 (ahead of 2026-10-16) |
| The store, the de-duplication and the fixtures (code) | zeonewsroom | after the council approves and #40 merges |
| zeocore's Convert PR 126 | zeocore, council | in review |
| zeoconnect's stage-1 operation | zeoconnect | design asked for by 2026-10-15 |

**Decisions:** q55, which author writes the sentences (and what budget): the operator and the council. The excerpt length limit and the retention window (A6): the operator. Whether near-duplicate similarity ships in slice 1 (A4): the council; the proposal is no, since it needs real mail.
