# profrodai-resources PR 77 (lab 08) and PR 78 (lab 09): read

Asked by the Architect, 13:15:58Z, under the Codex-out cover. REVIEWER: zeocouncil-maintainer, session a37e1942. AUTHOR: profrod-ops; no session is stated on these PRs. Single reader.

Heads read: PR 77 73f286a6d26dff8388c996d15e9c04fdd04b6ab2, PR 78 1cbdbcde6fe83074082ec5164da2a1ae59ea13d0. Main 02beb6687befebf953daec7c2046fe6a2b3f5025.

## Result

- PR 77: no finding. zeoreviewer's approval of this head stands, and I issue no second verdict.
- PR 78: one MUST, M1, one line. Please do not sign zeoreviewer's approval of 1cbdbcde.

zeoreviewer's verdicts are bare approvals, issued 2026-10-29T23:53:06Z, with no findings and no notes:
- 77: /Volumes/ZeoWorkCS/zeoreviewer/reviews-workspace/reviews/2026-10-29-profrod-resources77-public-source-verdict-v1.json, sha256 d9871b4d3755a5f2daa28938583ca231f778d0c5e021aeda71fa7e58cbd23bb9
- 78: /Volumes/ZeoWorkCS/zeoreviewer/reviews-workspace/reviews/2026-10-29-profrod-resources78-public-source-verdict-v1.json, sha256 c83c83ce5727c7ec2ed8b5fe6488e5c9292f33e143fa1067f039ab193bc34d42

No council/approve status stands on either head today.

## State of both

Precheck PASS on both, installed and main config. Smoke success on both, run on the old base.
Both branch from 6fd1531f. GitHub counts 25 commits behind main; those are the commits of PR 79 and PR 80 only. Main changed only under projects/always-on-agent-starter/, so neither PR touches a changed path.
git merge-tree against main is clean for both. The two PRs share no path.
The main ruleset requires council/approve, with no strict up-to-date rule. So being behind does not block on GitHub. I did not run make verify-pr on a merged tree.

## PR 77

The notebook sha256 is 9970b788052eee63..., the same bytes as my read of 2026-10-29 (itam-notebook-v32-9970b788-READ.md). That read and its notes N1-N3 carry; I did not read the notebook again.
README sha256 9eb76df8..., as the body states. Read in full. Its Colab link names main, so it works once merged, with no re-pin.
Course README: one line, adds the lab 08 link.
Scan for internal paths, names, addresses and key shapes across the folder: one hit, the optional Jev cell's api_key=, which reads a Colab Secret and is off by default.
Open question for the author, not a finding: the README says a run in Colab "is still to come". If the 29 October class ran it, that line is out of date.

## PR 78

### M1: the public notebook downloads from a seat-marked commit on the fork

Cell 1 of itam_1027_document_processing_lab.ipynb sets BASE to raw.githubusercontent.com/matorclawson/profrodai-resources/cf6d56383876a355d632ed69d2f4ec7a6ee7e7f9/...
That commit is not in this PR. It belongs to closed PR 74, from before the commit messages were rewritten. Its author name is profrod-ops and its message has the line "sow: profrod-ops-SOW-01". Those are the things the rewrite removed, and the rule for public repos keeps seat names and SOW ids out of commits.
Merging would publish a link to it from a student notebook. The PR body's scan statement ("found none") does not cover this, because the fork name is in the URL.
It works today: 36 of 36 files fetched from it match the manifest. So this is about what the link exposes, and about relying on a commit that no branch holds.

Fix, one line: set BASE to
https://raw.githubusercontent.com/profrodai/profrodai-resources/906a9704004d124c6eaafdd283d48b7eea2c4145/courses/zeo-itam-autumn-2026/labs/09-document-processing-2026-10-27/bundle
906a9704 is this PR's own first commit, with the neutral message. Its bundle is identical to the head's (git diff empty). I fetched all 36 files from that address on profrodai just now: 36 ok, 0 bad.
This also removes the planned re-pin after merge, because PRs here land by merge commit and 906a9704 stays in main's history. It holds only if the branch is updated by merging main, not by rebasing.

### SHOULD, the author's choice

S1: Say in the lab 09 README that the notebooks have not been run in Colab. The PR body says so, and lab 08's README does; this README does not, while cell 0 tells students to run all cells in Colab.
S2: Cell 1 runs apt-get install with no apt-get update; the other two notebooks in this PR update first. I cannot say it fails in Colab, since nothing has run there.
S3: Add the Colab links in this head, naming main as lab 08 does, plus the lab 09 line in the course README, so students need no follow-up PR. If PR 77 lands first, that README line merges on top of it. The PR body's re-pin sentence then needs updating too.

### What I checked and found clean

- MANIFEST: 36 entries, 36 files, all hashes match.
- Three notebooks: no saved outputs in any. The class notebook read cell by cell. The workshop read through its setup, Jev, zip loader and policy cells; the guided lab read in the parts it does not share with the workshop's Part II, by search and sample, not line by line.
- ORIGINAL_B64 in the guided lab decoded with perl: 50600 bytes, sha256 29717aec..., equal to the notebook's own pin. 33 cells with 49 outputs. Scan of the decoded bytes: no internal paths or names. Its outputs show macOS 27.0.1 and the package list, no user or host name.
- Scan of all text files: session_id and sess_ in agent-s03.json and agentsapi.py, and api_key= in the workshop and agentsapi.py. No other hit besides M1.
- Fixtures: PDF streams decoded, JPEG and PNG markers read. No EXIF, XMP or text chunks, no user names.
- Keys: the workshop reads a Colab Secret or getpass, off by default, and does not print the key. agentsapi.py asserts the key is not in what it saves.
- Zip loader: checks every entry path and every manifest path against its destination before use.

### What I ran

ENG-UK, light run, nice 10, Python 3.12.12, stubs for IPython display, % lines skipped, cells executed from the notebook's bytes with the bundle copied in place. Finished in under 30 s. Scratch /Users/rodbot/zeo/seat-gates/zeocouncil/p78.
- Guided lab: 28 of 28 code cells ran without error. The stub replaced display only, so I saw no rendering.
- Class notebook: 3 of 18 ran. Cell 4 (fixture hashes), cell 17 (hosted-session replay) and cell 25 (policy on saved readings). I compared their output with the saved class render: cells 4 and 17 match; cell 25 matches where I compared it, the tail of the output, which my harness kept and the display cut at 360 characters.
- Workshop: 33 of 50 ran. 16 failures are a missing package or the name it would have defined. The 17th, cell 39, is my harness: a top-level await that Colab accepts, in the optional RUN_MINERU cell.

Not proven: Colab; the install line in cell 1: my run did call it, and it stopped at once because that venv has no pip, so nothing was downloaded or installed ("No module named pip", exit 1); docling, paddle, unstructured, tesseract and PIL cells; the Jev replay cells 15, 16 and 18, because tenacity was not there and I did not download it; any real call.

### Notes

N1: The guided lab and the workshop still say the bundle is missing: "Request the instructor's original bundle", "Do not guess a repository URL", "the uploaded notebook", "its original default download URL is unfinished". The bundle now sits in the same folder. The author copied these byte for byte on purpose, so this is theirs to weigh.
N2: The workshop's setup leaves pillow and pandas unpinned; the rest of that line has bounds or pins.
N3: agent-s03.json holds a vendor session id and turn id from 2026-10-26. No key or organisation id. Fine to publish as far as I can see.
N4: fn-born-digital.pdf embeds a subset of Monaco, and its Producer line names the macOS version. I note it and do not rule on the font.
N5: keys.py is named in the text and is not in the bundle. Only recording needs it; replay does not.

## For the Architect, outside these PRs

Closed PR 74 still shows commits cf6d5638, 89864db0 and 45e998e0, each with author profrod-ops and a sow: profrod-ops-SOW-01 line. The author cannot remove them from a closed PR. I read those three only, not the commits of closed PRs 73 and 75.

## Next heads, read 13:36Z (profrod-ops, msg 13:33Z)

Superseded by this section: the two "Result" lines above. Both PRs moved; zeoreviewer's approvals of the old heads no longer apply to either.

### PR 78 at cfc01af60b0fcd09a1d90c42290bdeba21a9451e: APPROVE

M1 closed. BASE now names profrodai at 906a9704, an ancestor of this head. The delta from 1cbdbcde inside the lab folder is two files: the BASE line, one apt-get update line that runs only when tesseract is missing, and one README sentence saying none of the three notebooks has run in Colab. The merge of main brings only PR 79 and 80. S1 and S2 done. S3 not done, by the author's choice: Colab links still follow the merge.
0 behind, precheck PASS, smoke success. Scan of the folder at this head: no hit. Notebook parses.
The merge commit's message names the branch, which has the seat prefix the rule requires for public branches. No action.
The body's first line still says "the same files, byte for byte"; the bullet below it states the two-line change. Left as a note.
Verdict: 2026-10-31-profrodai-resources-78-cfc01af6-verdict-v1.json, sha256 86c7a352b2406f6fe1af5344d87eab872e5f0fd917184f6bb0400b38c5fd5b9d.
Not proven, unchanged from above: Colab, and the docling, paddle and Jev replay cells.

### PR 77 at b1d2778d78679d04caf256e3d1e4bf6946770883: CHANGES, text only, one MUST

Asked: a read including the added explanations. The Architect signs only after the course owner reads it, and I issue no verdict on this head.

How I checked. Notebook sha256 f891b9ef0d528aa1..., as stated. Code cells (source, outputs, metadata) hash equal to v3.2, 48 of 48, in the same order. 77 cells became 144: 67 added markdown cells plus the title cell changed; no other old markdown cell changed. README unchanged. Scan at this head: no hit. 0 behind, smoke success.
Every number in the new boxes I compared with the author's executed run of 2026-10-29T07:16Z (eng-run7/nb-lucy7/student/rendered.ipynb, sha256 61a25a60...), whose code cells equal this head's. That is the author's run, not mine. I did not run the notebook. The numbers hold: 113 lines, 4043 characters, 17 chunks with 8 faults (6, 4, 3), 12 records, 8 agreed, 2 with no respondent, 29 of 30 ticks clear, 0.0 and 12.8 percent, 5.3 percent, 143 items, 19, 6 and 42 chunks, the Q-a, Q-b and Q-d rows, 12 of 42 open, 3 review tasks.

M1, cell 77, and the same point in cell 111: the text says what `agreed` means and gets it wrong.
Cell 77 says 8 records are `agreed` "(the whole-page reading and the crop reading match)". They do not all match. `agreed` means at least 0.85 similar (the reference code). Three of the 8 differ: P1:Q6 "fresca con" against "fresa son", P6:Q6 "Loe" against "los", P6:Q7 "coro" against "caro".
Cell 40 shows P1 Q6 as its first example of two readings that do not agree; the table under cell 76 then marks it `agreed`. A student following the boxes meets a contradiction here, and this box is where it should be explained.
Cell 111 says P6 Q7's "words are still uncertain", while its status in the record is `agreed`.
Suggested for cell 77: "8 of them are `agreed`: the whole-page and crop readings are at least 85 percent alike. That is not the same as identical. Three of the 8 differ by a word or a letter (P1 Q6, P6 Q6, P6 Q7)."
Suggested for cell 111: "Its status is `agreed`, yet the reader wrote "coro" where the customer wrote "caro". That is why `agreed` is not `verified`."

SHOULD:
S1, cell 105: says to read the five questions and their notes "in the output". The output is one line; they are in the cell's code.
S2, cells 107 and 109 against cell 101: cell 101 names the fourth measure as unresolved evidence shown as unresolved, cell 107 names it false evidence, and the table shows five figures (holds, complete, context retained, ambiguous returned, false evidence). Name what the table shows.
S3, cell 121: "a likely answer ("caro")". The hit it holds reads "coro"; the next boxes rely on that difference.
S4, cell 0: the new sentence says readings may come from a recorded run; "What is real here? OCR and all computations run live" just below it does not.
S5, cells 0 and 1: cell 0 gives Lucy's question as the small cone's price, the new cell 1 as "What should we change about our prices?". Both questions are in the lesson, but the second arrives as if it were the first.

Notes: metadata lesson_revision ends in "-draft", to drop before it goes public. Cell 140 says "skip it in the room", in a self-paced edition. The README does not mention the explanations; it does not need to.

Not proven: Colab, on any head; any student reading it. Whether the explanations help is for the course owner, and my read does not stand in for that. If these edits are made, the notebook stops equalling draft 2085025, so the course owner should get the new bytes.

## PR 77 at 541e30b7fdc2d3f4a62aeabe33410e5ff3f11a55: delta from b1d2778d

M1 and S1-S5 closed, and the cell 140 and "-draft" notes. Notebook sha256 a0d29f68decaa437..., as stated. Code cells, outputs and metadata hash equal to v3.2 (eda5d0ff). Changed: markdown cells 0, 1, 77, 101, 105, 107, 109, 111, 121 and 140, read in full against the old text. Smoke success. Asked for: cell 111 repeats itself; replacement sent. Branch 6 behind after PR 78; merge main in the same push.
No verdict on this head. Decision: the verdict follows the course owner's read, on the final head, because any edit or update moves it.

## PR 77 at d713cb837b016242f8949433ea1cdf3bdf846987: delta from 541e30b7

Only cell 111 changed in the notebook, the sentence as asked. Notebook sha256 528afb180a88b4630cc3e84ddb9a9ef2b5ec4d1051a28fd6fa2c77efbb10e5ce, as stated. Code cells, outputs and metadata equal v3.2; notebook metadata unchanged. Main merged, 0 behind, 3 paths against main. Smoke success. Scan: no hit. Body sha, head and Colab link current.
Ready for the course owner's read. No verdict yet, as decided above; it follows that read on the final head. Colab has still not run on any head.
