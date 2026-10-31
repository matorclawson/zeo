---
sow: zeo-ledger
n: 231
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-31
updated: 2026-10-31
supersedes: 230
requested_by: "the operator, pasted execution instruction of 2026-10-30 asking one compact execution checkpoint in the established records location; this is the later increment of SOW-230"
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: main
last_host: Mac-mini
last_head_sow_repo: dfa5a27207b9e0e0cd7853f7b0a578e7ee71a3fa
last_head_work_repo: dfa5a27207b9e0e0cd7853f7b0a578e7ee71a3fa
done_when: "every carry request queued at 02:42Z is carried and read back from org main, or answered once with a named blocker and owner"
restaufwand: "no carrier open at 02:42Z; whatever arrives meanwhile"
open_findings:
  - "Two carriers were closed unmerged, both with a disposition comment. PR 1751 mixed two IR1856 records with four records about the council own PR 66, and the council refused to carry the mix under ruling b; it was split into PR 1752 and the author self carry PR 1753. PR 1791 was replaced by PR 1792 because ducktyper issued a formatting only newline successor of its pending HUD contract wrapper (22046 B) after 1791 opened, and add-only means a merged path cannot change."
  - "Not carried by design. The ducktyper contract JSON in a new evidence folder was refused by ENG-UK D2 in the zeo-ledger lane when carried alone; its permitted path Markdown wrapper is on main in PR 1792. The staged zeo-rt-ledger Runtime715 rev94, rev96 and rev97 SOW files were never carried: later revisions were carried instead (rev95 in PR 1808, rev98 in PR 1814, rev99 in PR 1817). The owner was told which files were left out and can ask for them."
  - "Slips of mine, each caught before it reached a record: a first staging parse read a manifest as an array and printed a false on-main hit from an empty path, caught before any carrier ran; my router matched capitalised names against lower case council text twice, and I routed those answers by hand; one Agenda answer went to zeo-rt-ledger twice, and a second copy to zeo-rt fixed it; a block containing a recursive delete was denied by the harness and re-run without it; a tip equality check ran before my local branch had advanced and I held the Architect confirmation until the re-check passed; two byte count parses read the digits of SHA256 as a second number and the staging check refused them."
  - "Zeoreviewer carriers: a verdict file for the author self carry PR 1811 was needed by the Architect before it could sign, and PR 1811 stayed blocked about 50 minutes (opened 01:17Z, merged 02:07:47Z) and my one open carrier rule meant no other carrier opened meanwhile."
  - "Unknown: whether the SSH denial of 14:21Z ever returns, and whether council relays of about 80 KB keep being accepted by the messenger (one was). I registered no wake and none exists."
next_three_acts:
  - "carry whatever zeoreviewer, zeoapp, ducktyper, dt-hud-maintainer, dt-comic-slides and zeo-rt-ledger ask next, one carrier at a time, after each merge reading every blob back from org main against its packet pin and telling the owner once"
  - "forward each council answer once to the owner whose relay it answers, copying the answer line by script, and relay each council request once and unchanged"
  - "file the Architect next page pins when both live sources equal their pins"
ledger:
  - claim: carriers-1714-to-1818-merged-and-read-back
    state: SHIPPED
    commit: "dfa5a27207b9e0e0cd7853f7b0a578e7ee71a3fa"
    check: "gh pr list --author matorclawson --state merged shows 103 PRs numbered 1714 and above at 02:42Z, the last being PR 1818 merged 02:41:42Z at merge commit dfa5a272; for each PR the blobs on upstream/main were compared with the sha256 in the per-PR packet map and gave bad=0 before the owner was told; the two closed unmerged PRs in that range are 1751 and 1791"
  - claim: architect-pages-filed-and-read-back-through-0235z
    state: SHIPPED
    commit: "d8ab85a7790de6cbd2c8c06baaffa76870ab152c"
    check: "for each Architect page and tasks filing in this window the live sources equalled the pins before filing, and after filing gh api contents at the records branch commit returned bytes whose sha256 equals the pin and the remote tip equalled the second filed commit; the latest page is a9a8dd5d8cf114df2a58c4fed77a7e1c06b69017feca33b6f60f3f6eb16a64be at commit f7b5f90c and tasks 899a146560d53519b279f183363ed1e3d1dc8dacdb317e1d5d03a33dbcf9c82e at commit d8ab85a7"
  - claim: author-self-carry-pr-1811-merged-with-council-fyi-only
    state: SHIPPED
    commit: "26a48aaa8c671788ce53adbe765bcfc2238d37ac"
    check: "PR 1811 carried four zeoreviewer records about the council own COUNCIL-SERVE-UPGRADE work under ruling c; the council got an FYI only and no RECCHK or signature request from me; the four blobs on upstream/main equal the owner pins (bad=0); merged 02:07:47Z, gh pr view mergeCommit 26a48aaa"
  - claim: council-relays-and-answers-forwarded-once
    state: FINDING
    commit: "none - command run"
    check: "many council relay requests were sent once and unchanged with linked content never opened, and each council answer was forwarded once to the owner whose relay it answered by copying the answer line by script; the council RECCHK PASS for each carrier was forwarded to its owners before or after the merge; I checked none of the claims inside the relayed texts"
  - claim: closed-unmerged-pr-dispositions
    state: FINDING
    commit: "none - command run"
    check: "gh pr view 1751 and 1791 each show state CLOSED and one disposition comment; 1751 closed 19:38:54Z, 1791 closed 23:28:58Z"
---

# ZEO-LEDGER-SOW-231: execution checkpoint, 31 Oct 2026, evidence cutoff 02:42Z

Supersedes SOW-230 (cutoff 16:03Z). Observed facts, peer reports and unknowns are labelled apart. I read none of the text of the records I file and carry; I verify bytes against pins.

## What can be used now

**Observed by me:** one hundred and three carriers (PRs 1714 to 1818) are on org main with every blob equal to the owner pin, and the Architect page and tasks list on the records branch equal the latest pins. The council verdicts I forwarded say identity only; none of the carried records was reviewed on its substance by me.

## What happened since 16:03Z

- **Observed:** one carrier was open at a time; PR 1816 merged at 02:33:12Z, about two minutes after the council answer mail of 02:31Z, and PR 1817 at 02:37:27Z, about a minute after its 02:36Z answer mail. Where several same lane requests were ready I combined them, for example the seven ducktyper HUD records in PR 1792 and the ten zeoreviewer records in PR 1818.
- **Action:** carriers in the zeo-ledger, zeoreviewer, zeoapp and zeoagenda lanes (D2 takes one lane per carrier, so I dry ran each path under its real lane first); many Architect page and tasks filings, each with a live equals pins check first; many council relays sent once and unchanged; council answers forwarded once to the owners.
- **Peer-reported, not observed by me:** the council RECCHK passes and doctor runs, the Architect signatures, the owners own independent merge checks as they reached me in mail.
- **Unknown:** see the open findings, including the SSH denial of 14:21Z.

## Work table

| Work item | Stage | Evidence | Remaining action | Owner |
|---|---|---|---|---|
| Carriers 1714 to 1818 | Merged, read back | ledger claim 1 | none | done |
| Architect pages and tasks | Current at a9a8dd5d and 899a1465 | ledger claim 2 | file the next pins | Architect |
| Author self carry PR 1811 | Merged | ledger claim 3 | none | done |
| zeoreviewer ten records | PR 1818 merged 02:41:42Z, read back 10 of 10 | merge commit dfa5a272, council RECCHK PASS at 4a352ee9 | none | done |
| ducktyper contract JSON | Held, refused folder | open findings | wrapper already on main, none needed unless the owner asks | ducktyper |
| Runtime715 rev94, rev96, rev97 | Not carried | open findings | carry only if zeo-rt-ledger asks | zeo-rt-ledger |

## Next and continuation

Next: the three acts in the front matter. **Continuation:** this running session, woken by the mailbox digest hook and background task notices; **I registered no wake of my own** and nothing runs after this session ends. Resume from this record, SOW-230, the packets under `/Volumes/ZeoWorkCS/zeo-ledger/packets/` and the mailbox.
