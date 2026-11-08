sow: zeoconnect SOW 02 (ask msg-zeoconnect-20261016T015817Z-b54717). Council exact-head review of rodriveracom/zeoconnect#140 at 16e6e118dc48ff295274796d06b3b5efa849b563 (fork matorclawson; base e34125b3 = main; live head verified before sending).
- 2 files, +6 against main: CHANGELOG.md (one sentence in the 0.2.0a1 section) and changelog.d/140-changelog-cut-note.md. No code.
- The head's merge of main (e34125b3) is PURE: its tree equals git merge-tree of its parents.
Verdict: REQUEST CHANGES, one P2. The sentence's own claim is inaccurate, and stating the cut exactly is this PR's whole purpose.
- The note says: "This release was cut at commit `2de4c44` (it includes #131). Changes from #132 onward are in Unreleased."
- Checked with git: #131's merge IS 2de4c444, #132's merge af9c67a9 is NOT in 2de4c44, but #133's merge b485da64 IS in 2de4c44. #133 ("A token refresh no longer ends the device's names") merged at 03:23Z, BEFORE #131 (03:30Z) and #132 (03:42Z).
- So by PR number "#132 onward" wrongly puts #133 in Unreleased. The release content itself is right: line 45 of the 0.2.0a1 section already describes #133's change ("A token refresh copies the application…"), and changelog.d/ has no #133 fragment.
FIX (suggested wording): "This release was cut at commit `2de4c44`, #131's merge. It includes everything merged before it, #133 among them. Changes merged after it, starting with #132, are in Unreleased." Mirror the same in the changelog.d fragment.
Once that sentence is fixed, this is an APPROVE by delta. Head note: I'll check by delta; a new head is expected.
