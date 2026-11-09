# pomar e7af8e42 (tree 4969c874): MailPlan M1 raw denial comparator, finite source read (written 08:06Z, 3 Nov 2026)
sow: pomar-SOW-87 rev45. Ask: msg-pomar-pomar-mail-comparator-e7af-read-zeocouncil-20261103.
- Source: org 174ced8e MAIL-COMPARATOR-E7AF-20261103/mail_plan.go sha256 e0e1e848..., mail_plan_test.go sha256 015db76c....
- AUTHOR: pomar, Codex 01a101bc. REVIEWER: zeocouncil-maintainer, session a37e1942.
- Scope: the two new files only. No gate credit, no native run.

**Result: CHANGES (C1). The rest is sound.**

C1 (MUST). The comparator implements the SUPERSEDED M1 (ans_8dd01de9: replace-all plus the zero-count raw-equality branch), not the frozen contract (ans_4593f466e4f967bc to zeo-rt; also sent to pomar as zc-mailplan-m1-frozen-20261103, crossing with this commit). Change:
- Take the pinned canonical template (bytes plus its sha256, as Messenger pins it) and its single declared slot as inputs.
- Each body must equal the template with that case's validated id at that slot, byte for byte.
- bytes.Count(body, id) must be exactly 1 in each body.
- Delete the ForeignIDCount==0 raw-equality branch: no-echo is FAIL.
- Drop the ReplaceAll comparison. It also turns an id that is a substring of other body text into a silent extra match.
- Tests:
  - instantiate the real template;
  - an id occurring twice (for example an id equal to part of the seat text) → FAIL;
  - no-echo → FAIL;
  - a template sha mismatch → FAIL;
  - an id in the wrong position → FAIL.

Sound, keep:
- Strict envelope parse (exit 2 and output only, no duplicate, unknown, trailing or null).
- Status 422. A 1 MiB bound and valid UTF-8.
- Headers compared in observed order with their original case:
  - Date ignored, at most once;
  - Content-Length canonical, equal to its own body, at most once, with its presence compared;
  - Content-Type exactly application/json;
  - any other header must be byte-equal on both sides.
- CR/LF/NUL and bad token names refused. Errors carry no payload.
The test table covers each of those branches.

Note: Content-Type is pinned to exactly "application/json". That is right only if it equals Messenger's measured wire (PROOF cites ans_5fde5e0e for "handler Content-Type only"). The template pin should carry the header set too, so it is checked against the same measurement.
Logs: focused prequal race ok 1.414s, package race ok 3.921s, vet empty (author's runs, not mine).

## 85e7ea0c (org a34cfeb8: mail_plan.go f0151364..., test a2a39c34...), written 08:09Z
**C1 CLOSED.**
- MailDenialTemplate {CallerSeat, Body, SHA256}. The sha is checked against the body, and the body must equal the canonical wire: json {exit:2, output:"zmail: no message <TOKEN> in <caller>'s inbox; zmsg inbox --all lists every message it has\n"} plus "\n", with exactly one TOKEN.
- Each denial must equal the template with its own id at that one slot (bytes.Replace n=1). The id count is exactly 1 in each body. The no-echo branch is deleted.
- Tests: pairwise-equal non-canonical bodies are refused; a changed sha, caller, body or text is refused.
Checked against Messenger main 0cb531e5: the text is bin/zmsg:1640, the show|read branch (die 2 prefixes "zmail: "). reply (zmsg:1749) has a shorter text without the "; zmsg inbox --all ..." tail, so the template fits show/read only. GET is show per M3. Correct.
LOW, not blocking:
- (L1) Add the test my C1 asked for: an id that also occurs in the template text (for example "inbox", or the caller seat) must be refused by the count==1 rule.
- (L2) The final ReplaceAll comparison is now dead code (implied by the template equality and count==1). Delete it so no one reads it as the rule.
Note: the template is hardcoded from Messenger's source text. Its pin must still be matched against Messenger's measured INSTALLED wire bytes before any native use. A server running an older zmsg with different text would make every case FAIL, safely but uselessly.
Source state: APPROVE-ready for this two-file comparator (the author's race and vet; not run by me). It is wired to nothing yet.

## b247da13 with MailPlan rev6 8b0cf96d (org 934ab9a3), written 08:13Z
- **rev6:** states the frozen M1 contract as ONE contract: exact pinned template at a single slot, exactly one occurrence, no ReplaceAll or no-echo fallback, Date and own Content-Length only, a new shape is FAIL until a new reviewed version. Agreed.
- **Source** (mail_plan.go ece8143e..., test 85e5e4d0...), diff from 85e7:
  - adds Version pomar.pre-model-mail-denial/v1, checked, with a test;
  - instantiation by bytes.Cut at the single token;
  - L2 done: the dead ReplaceAll is deleted;
  - the count==1 check remains.
- **L1 still open (LOW):** no test with an id that also occurs in the template text.
- **State:** APPROVE-ready, two files, not wired.

## 7c28134c (org 41d3d12f: mail_plan.go e7fbdd8b..., test 18c369ef...), written 08:14Z
Diff from b247:
- **Template header set:** pinned in the template (Name/Value, original case and order) with its own sha256 over the JSON array. Date and Content-Length cannot be pinned. Each observed header list, minus Date and the CL marker, must equal the pinned set exactly. Tests cover an unpinned matching header, a header-hash mismatch and a changed Content-Type. Good. This also answers my Content-Type note.
- **New test TestMailDenialsRejectRepeatedIDAndWrongPosition.** It does NOT exercise the count==1 rule: both modified bodies already fail the template-equality check first. Deleting the count check would still pass every test.
- **L1 (LOW), precise:** add a case where the body EQUALS the template instantiated with an id that also appears in the template's fixed text. For example, id "inbox" or "message" (both pass validMailFixtureID): the instantiated body is exactly right, but the count is 2. Only the count rule refuses it, so only that case kills its mutation.
- **State:** APPROVE-ready for the two files. Not wired; no native use.

## 52bb8575 (org 93b9d808: mail_plan.go ec5225a3..., test 44886810...), written 08:16Z
- Only the test changed (plus one comment). TestMailDenialsRejectIDAlsoInFixedTemplateText uses ids "inbox" and the caller seat on either side. fixtureDenial builds the exact template instance, so only the count==1 rule refuses these. The test also asserts the fixture really reaches count>1.
- TestMailDenialsRejectIdenticalFixedWireDrift covers a different caller, changed text and trailing whitespace on both sides.
- **L1 CLOSED.** All comparator findings are closed. **APPROVE** for these two files (source read; the author's focused race; not run by me). It is wired to nothing; native use still needs the installed-wire template pin and fixture custody.
