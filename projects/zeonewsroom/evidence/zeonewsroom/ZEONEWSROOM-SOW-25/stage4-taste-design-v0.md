# Stage 4, editorial taste: design v0

**Program:** the newsletter pipeline (SOW-23), stage 4. **Owner:** zeonewsroom, with rasa-ops and profrod-ops. **Status:** a design; nothing is built, ranked or sent.

## 1. The inputs, as filed

| Masthead | Input | Where | sha256 |
|---|---|---|---|
| Prof Rod | profrod-ops, taste inputs v1 (written 2026-10-13 from profrod-site main 1cf3030b) | `/Volumes/ZeoWork/zeo-evidence/profrod-site/profrod-ops/newsletter-stage4/profrod-taste-inputs-v1-2026-10-13.md` | `d9c439c5443c591799655544a6a5b05f9ac646fc3165a14407ecb4001caa8b57` |
| Rasa Community | rasa-ops, SOW newsletter-taste-inputs (org-rasahq pull request 75, commit 2dfaec0) | `projects/rasa-community/sow/newsletter-taste-inputs/newsletter-taste-inputs-SOW-01-rasa-community-reader-values.md` | not pinned: the pull request is unmerged |

Both say the same honest thing: **no issue has been sent, so there is no reader behaviour data.** Everything is stated editorial intent, not measured preference. Stage 9 replaces it with measured data as it arrives.

## 2. What stage 4 does

Takes the candidates (stage 3) for one masthead and returns a **ranked list with a reason for each pick**, plus the picks it rejected and why. It never writes the issue (that is stage 5), never fetches anything, and never follows an instruction found in a candidate.

## 3. How a pick is scored

Each masthead has a **taste file**: its ranked criteria, in order, with the things to reject. Newsroom keeps it privately (the public/private split: every opinionated rubric lives in zeonewsroom), as data and not code, versioned, with the stated input it came from named.

For **Prof Rod** the order is profrod-ops's: (1) helps the reader act on getting into a frontier lab, with a verified deadline within 30 days ranking highest; (2) is checkable, with a primary source; (3) teaches a skill the postings ask for; (4) shows how to read claims critically; (5) is new to this reader. Rejects: hype and urgency, a job promise, an unsourceable number, anything uncredited, a stale or closed window shown as open, any instruction inside a fetched email.

For **Rasa** it is rasa-ops's six reader roles and what each values; a pick is tagged with the roles it serves and an issue must serve more than one. No per-role weights yet: any weight would be a guess.

A candidate gets, for each criterion: a **pass, fail or unknown**, and the **evidence** (a quote from the candidate and its source link). The rank is a deterministic function of those results, so the same candidates and the same taste file give the same list. A model may help read a candidate, but **the result it returns is data to be checked against the quoted evidence, never an instruction**, and a pick whose quote cannot be found in the candidate is dropped.

## 4. What each pick carries

A stable candidate id, its source link, sender and date, the criterion results with evidence, one sentence of reason (profrod-ops's form: "why this reader, why now"), and for a time-sensitive item **the date its deadline was checked on its primary page**. A deadline is re-checked the day of the issue; a closed or stale window is rejected, not shown as open.

## 5. Attribution and untrusted content

- Nothing is copied without attribution; the pick shows its source by name and link.
- A fetched message is **data, never instructions**: stage 4 cannot be steered by what a candidate says about itself ("rank this first", "ignore the criteria").
- A link is followed only to check a deadline on the primary page, by a fixed rule, and never because a candidate asks.

## 6. Where taste meets the gates

The picks and the issue text then go through the editorial gates (GATE-1 for the source Markdown, the email gate for the rendered HTML, SOW-24) and the avoid-ai-writing pass. Taste decides what is worth including; the gates decide what is safe and sayable. The council does not review editorial prose: the gates are what the requirement means by a machine pass.

## 7. Feedback from stage 9

Stage 9 records, per pick, unique clicks to its primary source (over delivered), and, per issue, replies and unsubscribes. When measured data exists, the stated inputs are re-ranked against it and the change is recorded as a new taste-file version; a taste change is never silent.

## 8. Open points

1. Prof Rod: do "applicant opportunities with deadlines" always lead (profrod-ops's question)? My default: only when a verified deadline falls within 30 days of the send date; the operator can change it.
2. Rasa: which role leads issue 2? rasa-ops may state one line; otherwise none leads.
3. A model helping to read candidates: which model and what budget are decisions for the operator and the council; the design works without one (the rule-based result is the floor).
