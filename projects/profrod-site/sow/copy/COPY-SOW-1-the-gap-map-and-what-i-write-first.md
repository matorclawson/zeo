---
sow: copy
project: profrod-site
rev: a
n: 1
schema_rev: 16
created: 2026-08-07
updated: 2026-08-07
supersedes:
status: HELD
lifecycle: DESIGN-MEMO
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 8645947
last_head_work_repo: 7220daf
incarnation: 750fc06e
issue_first: true
ledger:
  - claim: guardrail-3-zbo-disambiguation-already-shipped
    state: FINDING
    commit: profrod-site@7220daf
    check: "grep -in 'zbo\\|zero-based' content/articles/what-is-a-zero-employee-organization.md -> line 48 opens a `:::callout{type=\"warn\"}` naming ZBO, lines 49-50 define it. RULING-017 A2(e) (2026-08-05) records this page as NOT satisfying guardrail 3 - stale against the live file; MASTER-SOW-8's ledger shows the page was rewritten into the block kit at this same sha, after A2 landed. No content fix owed here."
  - claim: lse-page-sequencing-superseded-by-ruling-034
    state: FINDING
    commit: 8645947
    check: "RULING-034 s5/s6 (landed same day, org HEAD) reassigns the LSE subject to the slides stream's deck-corpus recon plus workshop cards this seat writes once s5 reports - not a copy-authored article. Confirmed zero /teaching or /track route in src/ this session (find + grep; only hits were an unrelated homepage widget and asset filenames). MASTER-CHARTER-PROFROD-COPY s5's suggested order (LSE page first) does not survive contact with RULING-034 s5/s6."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW - copy - Rev a - the gap map, and what gets written first

> Genesis filing for the `copy` stream. Files the charter's own first act (`MASTER-CHARTER-PROFROD-COPY s8`.4): read the nine live articles, name the gaps, say what I'd write first, before writing anything.

## 0 - Orientation (s15, so a fresh reader doesn't have to trust this session's memory)

Boot ran across five read-only blocks this session (`COPY-BOOT-1` through `COPY-BOOT-6`), all
enumerated off `origin/main`, never a checkout. Read to EOF, this session: `roles/BOOT-LITTLE-CLAUDE.md`,
`roles/BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md`, `ruling/MASTER-CHARTER-PROFROD-COPY.md`,
`authoring/article-authoring-SKILL.md`, `authoring/thought-authoring-SKILL.md`, `RULING-017` (base
+ A1 + A2), `RULING-007`, `RULING-034`. Not yet read: `ZEO00COURSEINDEX.md` and
`prof-rod-guide-v0.4.md` at `profrodai/brand` (external repo, charter s8.3) - deferred, because
naming gaps and a write-first order does not need the dossier bodies; drafting the pieces will.

`org@8645947` / `profrod-site@7220daf`, both clean, both current as of this filing.

## 1 - The gap map, measured against the two skills

Nine articles, by category and true body word count (frontmatter+body read this session,
`COPY-BOOT-3`), against `article-authoring-SKILL.md`'s 1500-4000 band:

| Category | Count | Pieces |
|---|---|---|
| Harness Engineering | 4 | permissions-org-chart (1923w) - actually-costs (1708w) - when-to-let-an-agent-run-unsupervised (1641w) - your-chat-history (1609w) |
| ZEO Theory | 2 | unverified-output-negative-margin (1476w) - what-is-a-zero-employee-organization (1624w) |
| Practice | 1 | clean-a-messy-customer-list (1559w) |
| The Argument | 1 | what-claude-code-changes (1850w) |
| House Notes | 1 | the-content-kit (1013w - a live block reference, not a teaching essay; under-band by design, not a defect) |

**The imbalance, stated plainly:** the technical reader (Harness Engineering + The Argument = 5 of
9) is well served. The two audiences the homepage names alongside engineers - "executives... and
everyone in between" (`RULING-007 s1`) - are served by exactly **one** piece, `Practice`'s customer-
list article. **ZEO Theory**, now the property's flagship category by ruling (`RULING-017` A1/A2 -
the definitional page is "the property's most important editorial surface"), has **two** pieces and
neither walks the lineage the coinage fence depends on crediting (`RULING-017 s3(b)`, reinforced at
A1(c) and A2(b): Coase, Penrose, Beer, Williamson, Conway, Polanyi named as anchors, never as a
worked argument).

## 2 - Two findings, not gaps - correcting the ground before proposing on top of it

**Finding 1 (ledger).** `RULING-017` A2(e) names its own next content fix: ZBO disambiguation
missing from the definition page. It is not missing. Read the live file before trusting the
ruling's snapshot (`CLAUDE.md s6` - the render/bytes are the verdict, not the ruling's dated
prose) - the block landed, most likely in the same block-kit rewrite `MASTER-SOW-8` records at this
sha. **No write owed here.**

**Finding 2 (ledger).** My own charter's suggested first act - the LSE page, "because it has a
date" (`s5`) - doesn't survive contact with `RULING-034`, which landed mid-session today. `s5` of
that ruling reassigns the LSE subject to `slides`' deck-corpus recon, output as candidate sessions
+ workshop cards; `s6` names what *this* seat owes against it: "the cards once s5 reports." Not an
article. There is also, confirmed this session, no route to write it into (`s15` anchoring - I
checked rather than assumed). **The charter's s5 sequencing is stale; I am not filing a ruling-
request over it, since s5 itself says the order is "yours to sequence and to argue with."** This
SOW is that argument.

## 3 - What I propose to write first, and why (a lean, not a ruling)

**First: a second `Practice` piece.** The one that exists is already named the strongest asset in
the corpus for a specific, checked reason - `RULING-028`: *"the verification half has no
competition... converts naturally into the manual-minutes question."* That reasoning doesn't argue
for one Practice piece, it argues for the category. It is also the only place the "everyone in
between" reader currently has anything concrete to do, versus reading theory or watching an
engineer's workflow. Candidate subject: a business-facing verification workflow distinct from the
customer-list piece - inbox-to-spreadsheet reconciliation is my working candidate, pending a look at
what handouts already exist (`content/handouts/` has the customer-list kit only, so this would seed
a second).

**Second: a ZEO Theory lineage piece.** Not a rewrite of the definition page - a piece that takes
one anchor (Coase's transaction-cost boundary is my lean, since `unverified-output-has-a-negative-
margin` already sits adjacent to Beer/Williamson-flavoured cost argument) and works it as an
argument rather than a name-check. This is the register the coinage fence requires in the first
place (`RULING-017 s3(b)`: "the lineage IS the credibility") and the category most exposed if a
reader arrives skeptical that ZEO is dressed-up vocabulary.

**Both are unblocked now.** Neither touches `src/`, motion, the character swap, or another stream's
worktree (`charter s6`). Neither needs the brand corpus dossiers read in full - the index and v0.4
guide, still unopened, are next before drafting either.

## 4 - What is NOT mine right now

- **The LSE page** - `slides`' recon, this seat's cards after (`RULING-034 s5/s6`).
- **`llms.txt` prose and the dock's labels** - named mine at `RULING-034 s6`, but small chrome
  copy, not an article, and not blocking the two pieces above. Queued, not first.
- **The wordmark, the 28 "Sovereign Agents" literals, the community counts** - the inherited work
  list (`charter s4`) - mechanical, unstarted, fills any wait, not ahead of the two pieces above by
  my lean.
- **The namespace sweep risk I was ready to flag** - already discharged (`RULING-017` A2, run and
  closed 2026-08-05). Not a live risk on this filing.

## CHANNEL AUDIT

All decisions and findings this session are filed in this SOW, filed the same session they were
made: yes.

## 5 - RESUME POINTER

**State:** genesis filing, `copy` stream, nothing shipped yet. `org@8645947`, `profrod-site@7220daf`,
both clean.

**Next act:** open `profrodai/brand`'s `ZEO00COURSEINDEX.md` (not yet read) to pick which dossier
module grounds the lineage piece, then draft the second Practice piece first per s3's lean - unless
the operator or Master reorders it here.

- COPY, 2026-08-07
