# zeomessenger PR 22 review, inbox-export/v1, head cc955ba8, base 015491d0 (PR 17)
2026-10-10, Architect. Bundle and SHA256SUMS verify. Reproductions: evidence/repro/zeomessenger-pr22/zm22-repro-v1.sh and -v2.sh, fixture stores only, never the live store.
Verdict: CHANGES REQUESTED.

F1 blocker. A message without a subject renders wrong. IFS tab is whitespace for bash read, so the empty subject field collapses and every later field shifts: the body's base64 becomes the heading, the quoted body is empty, and body sha256 is e3b0c442..., the empty string. Repro: send without --subject, export --markdown. The fixtures always pass --subject.
F2 blocker. Bare export, the export/v1 contract, now goes through the inbox-export bounds and scan: exit 5 above 500 items, above 4 MiB, or on any credential-shaped body. It used to succeed. Repro R1 and R3.
F3. Bare export/v1 advances the inbox-export watermark and appends an inbox-export receipt. After any export/v1 run, export --markdown --since last selects 0. This is the same class as the outstanding defect the author found. Repro R2.
F4 blocker. --out through a symlink writes into the managed root: instances/alpha.json was overwritten with markdown. The ROOT check is a string prefix on the unresolved path, and cp follows the destination link. Repro R6.
F5. The org-repository refusal matches only rodriveracom/*. A zeroemployeeorg/zeocore checkout is accepted. Repro R7.
F6. The scan misses sk-ant-, sk-proj-, GOCSPX- (Google OAuth client secrets, which the operator is creating today for zeoconnect), AIza and JWTs. Repro R5.
On the author's question 1: the split is right. The CLI's bare verb keeps export/v1, and the API defaults to the new spec. F2 and F3 are the rest of keeping that promise.

## Re-review at 3f928253, fast-forward from cc955ba8
The bundle and its 11 SHA256SUMS verify. repro/zeomessenger-pr22/zm22-repro-v3.sh re-runs F1 to F6, and all are fixed:
- F1: a no-subject heading; the body sha256 equals the stored body bytes (84cbd4bb...); an empty line is quoted as a bare >.
- F2: bare export over the bound and with a credential body returns export/v1 with 3 items at rc 0.
- F3: no watermark and no receipt from bare export.
- F4: a symlinked file and a symlinked parent are both refused, and the store is untouched; a plain directory still writes.
- F5: a zeroemployeeorg checkout and its subdirectory are refused.
- F6: sk-ant, sk-proj, GOCSPX, AIza and a JWT are each refused.
My two first STILL results were my own test's faults, a trailing newline from jq -r and a receipt from an earlier markdown export in the same store. Both were re-checked.
Gate run here: go vet clean, gofmt clean, go test ok in all 4 packages, inbox-export-v1 89/89, export-v1 41/41.
Note: --out alone now selects inbox-export/v1 JSON, which is intended, since bare export/v1 takes no flags. Verdict: approve.

## Re-review at bc34fbfe, fast-forward from 3f928253
The 11 SHA256SUMS verify. norm9 pads the fraction to 9 digits for the projection sort and for both sides of the --since comparison. created_at is emitted verbatim. It is correct and, I agree, a bug fix to deliver the declared chronological order, not a contract change. Approve at bc34fbfe.
Consequence: zeoapp PR 79 parse() checks order and the since position by RAW string tuple, so a correctly ordered colliding export (.41Z after .4Z) would be refused as invalidReply. zeoapp must compare with the same normalisation. PR 79 is moved to changes-draft.
