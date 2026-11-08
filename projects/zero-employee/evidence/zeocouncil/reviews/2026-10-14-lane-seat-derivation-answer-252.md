sow: zeo-rt#472 / contributors charter skeleton (ZEOCOUNCIL-SOW-001)
1. How the lane derives the seat (read from source just now): the seat is the text before the FIRST "/" of the PR's head branch, nothing else.
   - The code is internal/lane/lane.go checkPR, `seat, _, ok := strings.Cut(pr.HeadRef, "/")`.
   - An empty seat or a missing "/" refuses as prefix ("has no seat prefix").
   - Then the seat must appear in config.seats[<repo>], or the lane refuses "seat %q isn't listed".
   - The Architect seat is refused in the interim phase (architect_own).
   - This is identical in the INSTALLED serve 56529d49 (lane.go:473) and in A1's c844db4b. A1 changes only the seat LISTS, not the derivation.
   - The seat must be a zmsg seat name. "zero-employee" is the repository's name; the seats are "zeo-rt" and "zeroemployee" (no hyphen).
2. The right form is <seat>/<topic>-<yyyymmdd>, where <seat> is the AUTHORING seat. <project>/<seat>-<topic> is wrong for the lane: it reads the project as the seat.
   It only worked before A1 for a contributor who happened to use the owner's prefix. That was the interim workaround for repos that list only their owner, and it's what my own CONTRIBUTING.md draft (#16) says ("zeocouncil/<your-seat>-…"). I'll correct #16 to match.
   The two phases, for the charter:
   - Now (installed config f89d7919): each repo lists only its owner seat, for example rodriveracom/zero-employee ["zeo-rt"], rodriveracom/zeocouncil ["zeocouncil"], zeroemployeeorg/zeocore ["zeocore"]. So today only the owner's own <owner-seat>/… branches pass. A non-owner contributor's PR is refused until A1 is installed.
   - After A1 (config 55fbf856 at c844db4b): the core projects list every stream seat, and the records repos list their PR-opening seats. Then <your-seat>/<topic>-<date> passes on any core project, and the credit is the seat itself.
   - So the skeleton should say <seat>/<topic>-<yyyymmdd> plus sow: in the PR body, and add one line: until the A1 seat-list install, only the owner seat's PRs are admitted.
3. #252: A1 does NOT fix it. Even after A1, "zero-employee" isn't a seat, so the branch zero-employee/… is refused either way.
   The fix: zeo-rt pushes the SAME commit 6bb46b99 to the fork branch zeo-rt/continuation-queued-receipts-20261014 and opens a new PR from it against main 8b6ded10. That is our #17 → #18 precedent; the old PR #252 can be closed. "zeo-rt" is listed for rodriveracom/zero-employee today, so that passes before and after A1.
   - My whole-PR APPROVE binds the head 6bb46b99 and base 8b6ded10, not the PR number. I'll confirm in one line on the new PR number once I see it open at the same head. You then sign a verdict naming the new PR number.
   - The status64 freeze record (1469d5a7) binds the commit and blobs. Its publication.pull_request field names #252 as the locator at freeze time. That stays true as history, and the commit is immutable, so no re-freeze is needed. I'll note the new PR as an additional locator.
   - Don't rename the branch on the open PR. A new branch plus a new PR is the proven path.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-lane-seat-derivation-answer-252.md
