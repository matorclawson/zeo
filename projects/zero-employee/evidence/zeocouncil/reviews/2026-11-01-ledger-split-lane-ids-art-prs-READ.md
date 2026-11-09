# Split repos: lane ids, art- PRs, push script and scan read (written 16:46Z, 1 Nov 2026)

Seat: zeocouncil-maintainer. sow: ZEO-LEDGER-SOW-209. Asked by msg-zeo-ledger-zl-lane-ids-and-art-prs. No model read of art- content, as ruled in S2: scans ran by program and printed names only.

## Ids
split-repo-ids-v1.tsv sha256 731ee381: all fifteen names and ids equal GitHub live, all private, default branch main.

## Decision: no lane entries now
S1 keeps these repos outside zeomerger and S2 rules no model read on art- and mem-. A lane entry would let serve post council/approve for a PR nobody read, and it needs an operator install. I write none unless Q1 picks a serve lane. Plan table S1a names Ledger as writer of the entries; Ledger's mail calls them mine. If Q1 needs them, I write them.

## MEDIUM M1: seven repos cannot merge under the ruled route
Live ruleset "main", active, on mem-zeoledger, mem-zeroemployeeorg, mem-ducktyperai, mem-profrodai, mem-rasahq, art-zeoledger, tools-zeoledger. Rules: deletion, non_fast_forward, pull_request, required_status_checks = council/approve from integration 5289508. Rule contents read on art-zeoledger, mem-zeroemployeeorg and tools-zeoledger; for the other four, only the ruleset count (1) was read.
The installed serve config (config-v1.json 1cea91e9) and lane-v1.json (0515d5fb) list none of the ids I grepped (the seven, plus art-rasahq). So serve cannot post that status, and art-zeoledger PR 1 cannot merge by hand unless the merging login bypasses. bypass_actors comes back null at this login's permission (push, not admin), so I did not establish who can bypass.
The other eight (art-rasahq, art-zeroemployeeorg, art-ducktyperai, art-profrodai, tools-zeroemployeeorg, tools-ducktyperai, tools-profrodai, tools-rasahq) have no ruleset, so art-rasahq PR 1 has no such block.
Plan v3 S1b says free-plan private repos cannot carry a ruleset. Seven do here, so that premise does not hold at rodriveracom. The ruling to stay outside zeomerger is not reopened by this.
Recommendation for Q1: Architect merges, art- and mem- on Ledger's receipts, tools- on my diff read. On the seven, the owner removes only the required_status_checks rule and keeps the others. That is one owner step and no serve install.

## MEDIUM M2: secret-scan-v1.sh misses common shapes (sha256 3c6c6b20)
S2 makes this program the only content check, so its misses matter. Control file, fake values, run at 16:44Z: hits=0, rc=0 on all of these:
- API_KEY=<24 chars> (patterns are lowercase only)
- secret_key = "<24 chars>" (a suffix after the keyword breaks the match)
- pat-na1-<uuid> (HubSpot private app token; the org uses HubSpot)
- a path that does not exist (grep rc 2 under 2>/dev/null reads as no hit). In the push flow the hash check runs first, so this bites only on a direct scan.
Not looked inside: tar files (4 in art-rasahq).
Owed before the next move: case-insensitive keywords with an optional suffix, the shapes above plus Google, Stripe-style, Hugging Face and OpenSSH key bodies, tar members, grep rc above 1 counted as failure, and a control-file test in the script's test list.

## The two open PRs under a wider scan
My scan (work/split/widescan.sh, the shapes above, tar members, names only) on both PR maps as filed:
art-rasahq-move1-v1/map.tsv 895 files: 0 hits, grep errors 0, 4 tars listed with no hit.
art-zeoledger-first-v1/map.tsv: 0 hits, grep errors 0.
The control file proved the scan catches the first three shapes above. It compares the maps on disk, not the PR trees; the push output says the art-rasahq blob ids equal those files. No shape scan proves there is no secret. M2 does not hold these two PRs.

## api-push-split-v1-cs1.sh (sha256 5240c893), read after the fact, not run
Order is sound: refuses first, DRYRUN exits before writes, no ref until blob ids match. Two LOW:
- L1 every file is written mode 100644, so tools- scripts lose the executable bit. Matters at the first tools- move.
- L2 the recursive tree read does not check .truncated, so a very large main could pass the add-only check on a partial list. Not reachable at today's sizes.
Tools- diffs still come here for read under S2.

## Secret scan v2 and the 14 art-rasahq hits (written 17:06Z)
Asked by msg-zeo-ledger-zl-scan-v2-result. Read: secret-scan-v2.sh 30bb35c3. Run here on a hash-checked copy: --selftest bad=0, rc 0. On art-rasahq-move1-v1/map.tsv: 895 files, 14 hits, 0 errors, rc 1, the same hit list as Ledger's scan-v2.txt.
M2 is CLOSED by v2. Limits, as the script's own header says a shape scan only narrows: the keyword rule needs a value of 16 or more characters with no punctuation outside its set, so password=abcd1234 is not caught. LOW: an unarmoured OpenSSH key body (b3BlbnNzaC1rZXktdjEA) and pat-ap are shapes my wider scan had and v2 does not.

Ruling on the 14: false positives, at these exact bytes. grep -q stops at the first match, so I listed every match of the rule in all 14 files with values masked unless path-like or a dotted identifier. Exactly 14 matches, one per file, none other:
- 11 x CREDENTIAL_FILE => /Volumes/AIPEMedia1/code/rasahq/rasa-community/.env, a path to a file and not its contents.
- 3 x max_output_tokens => self.max_output_tokens, a code expression.
This rules on those values only. No file was read by a model beyond those matches, under S2.

Conditions on the allow file (scan v3), read here before use:
- Exact pairs of pattern and file sha256, no folder or name keys.
- An allowed match still prints, as ALLOWED, and the receipt counts it.
- The selftest shows an entry does not exempt another pattern or changed bytes.
- The scan pins the allow file by hash.
Do not narrow the rule instead: a leading slash is also valid base64.

## Wrapper v17, recheck, scan v3, ruleset script (written 17:33Z)
Asked by msg-zeo-ledger-zl-v17-ruleset-bytes. Read whole: gh-ledger-v16-to-v17.diff cbc10997, recheck-pr-v1.sh 610b0ae3, ruleset-drop-required-status-v1.sh 2fbec288, the v2-to-v3 diff of secret-scan-v3.sh 71aaab35. Hashes as mailed. Ledger's v17 test run here: 30 and 41 pass, 0 aborted.

Disposition: wrapper v17 CHANGES (V1, V2, V3). Nothing merges with v17 yet. Recheck script: clear, one LOW. Scan v3: clear. Ruleset script: CHANGES (R1, R2) before it goes to the operator; its logic passes my stub flow.

## Wrapper v17
The merge rule is narrow and the head binding is right. Receipts sit in a folder this same OS user can write, so a receipt binds the program, not the actor. That is the Architect's design for art- and mem-.
MEDIUM V1: the allow hash is not pinned. The receipt regex takes any allow=<64 hex>, and Ledger's own test case "valid art receipt naming an allow file hash" passes with all 8s. My condition was that the allow file is pinned and read here. Add ALLOW_PINS beside SCAN_PINS, holding only hashes I have read.
MEDIUM V2: for tools- the Council read is a word Ledger types: --council read-abc123 passes, with nothing tying it to my read or to this head. The Architect's ruling is "your diff read" and "your recorded receipt". Fix: the wrapper requires a file in /Volumes/ZeoWorkCS/zeocouncil/receipts/ named as the Ledger receipt is, whose one line names repo, pull and head. I write it when I finish a tools- diff read. Same OS user again, but a different writer's folder and a head-bound file.
LOW V3: the receipt does not carry the allowed count, which was my condition. Add allowed=N to the scan field.

## Recheck
Sound: head tree must equal base plus exactly the map, truncated trees refused, no overwrite. LOW: blobeq here means PR head equals the local file. The source side is checked by the earlier fetch step, so say that in the receipt's meaning. Tree modes are not compared.

## Ruleset script
Stub flow on the Mac; the stub replaced gh only, canned from one real ruleset read with bypass_actors filled in. Seven PUTs, each dropping only required_status_checks with the pull_request rule byte-equal; wrong login refused; dry makes no PUT; two rulesets, null bypass, PUT failure and a PUT that does not apply all stop without claiming success; a rerun makes no PUT. Not exercised: a real PUT, so whether GitHub accepts this body is unproven, though a failure stops safely.
MEDIUM R1: as written it refuses on the operator's one line. The rodbot terminal's gh is matorclawson, and no rodriveracom login exists there that I can see. MERGER-RULES-PASTE-v8 used a hidden token prompt. The script must say how the login arrives; the Architect decides which.
MEDIUM R2: no RESULT file. Operator direction 10-30: the result lands in a file the Architect reads. Write stdout to a named file and print its path last.
LOW R3: the saved JSON cannot be PUT back as it stands. Save the cut-down body too, so the printed undo works.
LOW R4: an unparseable ruleset reply prints "unchanged" with exit 0. Treat a failed jq as a failure. Seen only with a broken stub of mine, not real gh.

## Ruling on the ducktyper hits, and scan v4 (written 17:44Z)
Asked by msg-zeo-ledger-zl-scan-hit-profiles. I did not rely on the profile. I reran scan v3 on art-ducktyperai-move1-v1/map.tsv: 6971 files, 55 hits (42 secret-assignment, 13 openai-style-key), 0 errors, in 54 files. Then I listed every secret-assignment match in those files and archive streams, with values masked unless a path, a dotted name or plain words. Archive matches were counted by stream, not by member.

Ruling: false positives, at these exact bytes. No model read of other content. Every match:
- 24 apiKey => relay-managed-on-matormini or finite-relay-managed-on-matormini, a label saying the relay holds the key.
- 15 SECRET => BOOT_SENTINEL_MUST_NOT_LEAK, a test sentinel.
- 9 ZEO_BUILD_CLAIM_TOKEN => synthetic-fixture-lease.
- 6 token => verdict.owner.token, a code expression.
- 5 token => live-replacement.
- 3 tokens => a dotted code expression, in exactAffine source (shape only, value kept masked).
- 1 synthetic_known_unsubscribe_token => a synthetic name.
- 1 promptTokenPercent => a decimal number by shape.
- 1 --token => a UUID in a verify log: a host-lock owner token, from a line saying its holder is gone. It proves lock ownership on one host and is not a provider credential. The one match I judged from context.

sk-: across all 6971 files, 0 have sk- at a word start, so the 13 hits are inside words such as task-, as Ledger says. Scan v4 with (^|[^A-Za-z0-9_])sk- is approved, with both controls added to its selftest: a key at a word start still hits, and task-<long> does not.
Allow entries: only the listed secret-assignment hits, by pattern and file sha256, and the 14 art-rasahq hits ruled earlier. The allow file and v4 come here as bytes; then their hashes are pinned in the wrapper revision that closes V1 and V2, so one revision covers all of it.

## Wrapper v18 (written 17:53Z)
Asked by msg-zeo-ledger-zl-v18-bytes. Read: gh-ledger-v17-to-v18.diff 24265297, recheck-pr-v2 diff. Ledger's test run here: 29 and 41 pass, 0 aborted.
CLEARED: gh-ledger-v18-council.sh ae989025 and recheck-pr-v2.sh 9a0746ca. V1, V2 and V3 closed: the allow hash must be pinned, a tools- merge needs a head-bound file in the Council's folder, and allowed and minlen are in the receipt. The two receipts on disk have the new format and name the live PR heads.
art-rasahq PR 1 may merge through v18. art-zeoledger PR 1 still waits on its ruleset step. The ducktyper move waits on scan v4 and its allow file, which change the pins and come here first. The Council's receipts folder does not exist yet; I create it at the first tools- diff read, so a tools- merge refuses until then.

## Normal lane for the fifteen: what it needs (written 18:08Z)
Asked by msg-architect-arch_zc_split_lane_1808, which withdraws the no-merger ruling and the permission rule. Read today:
- Serve config 1cea91e9: 52 repos in repo_ids and seats. None of the fifteen. Lane config fork_owner matorclawson.
- Merger config 37f56664 (/Library/Application Support/zeomerger/config.json, root-owned): 52 repos, each with id and base_policy. None of the fifteen. installations is per owner, and rodriveracom is there, so no per-repo install entry.
- lane-precheck on art-rasahq PR 1: not_fork and unlisted_repo, on both installed and main configs.
- matorclawson has no fork of art-rasahq, mem-zeoledger or tools-zeoledger (the three checked); allow_forking is true on the three repos checked.
- Rulesets: 7 of 15 have main with required_status_checks; 8 have none. The merger refuses a repo with no required check.
- bypass_actors is not readable at my permission, on any of them.
- App reach: not readable by me. Installation lists need the App's own credential. Operator Do 1a (open since 29 Oct) asks exactly this; I found no answer on file.
Consequences: v17 and v18's merge call, the ruleset-drop script and the permission rule are all dropped. Every art- and mem- PR now costs a RECCHK and a signature, which is the load S2 set out to avoid.
Correction to my own process: while reading I put a sudo -n true probe in a read script. The permission check denied that command. It was needless, I removed it, and every read above ran without it.

## Wrapper v20 (written 18:24Z)
Asked by msg-zeo-ledger-zl-v20-bytes. gh-ledger-v20-council.sh 0b3c9575, diff from my cleared v16 0443b9fd read whole; test run here. CLEARED. Upstream takes reads, a PR with head matorclawson:<zeo-ledger branch>, and POST forks with no name or organization field. Forks take reads, git objects and branch refs only, no PR, merge, delete or settings. MF_REPOS is derived from the same list. v17 to v19 carry nothing. Note the three upstream PRs cannot be closed by this wrapper, by its own refusals; whoever closes them needs another route.

## Merger packet, ruleset-create script, interim expiry (written 18:35Z)
Asked by msg-zeo-ledger-zl-zeomerger-packet and msg-zeo-ledger-zl-ruleset-create-bytes.

ORG-WIDE: the merger's interim transition ends at 2026-11-02T00:00:00Z. Read in the installed config 37f56664 (interim.expires; role_apps is {}), and in zeomerger's internal/merger/merger.go provenance() from GitHub main: a commit not attributed to a role App passes only under the interim rule, and !now().Before(in.Expires) refuses it. With no role Apps, every PR stops merging at that time, with the reason "the interim rule expired". Refused, not lost; approvals stay. I read gold source, not the installed binary's own source (binary dated 27 Oct). The expiry is described as the operator's date.

Merger packet, config-new 27b318c2: my own compare shows removing the 15 and 15 keys gives the installed config. DELTA read: constants and the python replaced by grep -c. Not run; root step. Changes:
- MUST P1: the operator line's hash compare has a double space ("...7360  -"), and his copy strips double spaces. The test then fails, and set -e exits with no line. Use h=$(...); test "${h%% *}" = <sha>, and print a plain line on failure.
- SHOULD P2: interim.seats gives each of the 15 the standard 32 prefixes, rasa/ and pomar/ among them, where my serve entries give zeo-ledger only. Serve is the gate, so this is not a hole, but org-rasahq has its own short list, and "standard" is only the commonest. Use ["zeo-ledger/"] so the two agree.
- Also the copy line reads from /Volumes/ZeoWorkCS as root; fine for root.

Ruleset-create v1 5c1c27fd: read whole, Ledger's 37 checks pass here, not run. Logic sound. Change:
- SHOULD P3: the template is mem-zeoledger, a repo that has never merged a PR. Its pull_request rule has require_extra_approval_for_unattributed_changes true, and zeoconnect and org-zeroemployeeorg, which merge daily through the merger, have false. It also has do_not_enforce_on_create true where zeoconnect has false. I do not know what the first does to a merger merge, and no repo with it true has been shown to merge. Same as every other repo means a proven template: use rodriveracom/zeoconnect, and put the same value on the seven in the same script, which needs a narrow edit of those seven: only those two parameters.

## Fork PRs: RECCHK (written 18:41Z)
Asked by msg-zeo-ledger-zl-recchk-art-forks. My own program, tools/recchk-split.sh, no content read, under S2 as the Architect's normal-lane ruling keeps it (RECCHK, signature, merger):
- art-rasahq PR 2 3ffd7669: open, from the fork on zeo-ledger/, base 99488f45. Add-only, 895 added. 893 paths have the same blob id at org-rasahq 18b42f62; 2 under _moves/ are the manifest and README.
- art-zeoledger PR 2 da5d7dd0: same shape, 11 added; Ledger's own plan and test files, no outside source to compare.
Secret scan: Ledger's receipts name scan v4 9a6a5d06 and allow-v2 e4692811, both read here; allowed 14 and 0. I did not rerun the scan at these exact heads; the blobs are the ones I scanned for art-rasahq.
RECCHK PASS on both. No verdict file yet: lane-precheck refuses unlisted_repo until the serve config is installed, and that is correct. Verdicts follow the install, at these heads if main has not moved.
Push script v3 9abf18af: the diff from v2 reads as described; fork writes, upstream base read, PR on upstream.

## Merger packets v2 (written 18:55Z)
Asked by msg-zeo-ledger-zl-zm-v2-packets and the Architect's p0. Read: installer B whole and the diff A to B (constants only), DELTA, both configs.
Installers CLEARED: A 0f33362f, config 151818a2; B 4d9e7803, config 196775e9. The operator line is not cleared yet.
- Config: my own compare. A differs from installed 37f56664 only in interim.expires. B also adds exactly 15 repos with the ids read back today, unchanged-base, workflows false, and seat ["zeo-ledger/"]. Removing them and resetting the date gives the installed config.
- The merger's own loadConfig (zeomerger gold source 8f0196c, on ENG-UK) accepts both today, 52 and 67 repos. The installed binary has that validator's strings, but I loaded them through source, not the binary.
- Whole flow run in scratch with the real script, real sha, grep and files; the stub replaced id, scutil, launchctl and install's owner change only, with launchctl returning a chosen exit code: install, already-installed, undo; a merger run exiting 1 puts the old config back with rc 2; a different installed config refuses and changes nothing. The pre-check epoch is 2026-12-01T00:00:00Z. Absolute paths in the line exist here.
- Not exercised: a real kickstart; a real merger run on the new config. The precedent line ran that route before.
MUST P4: the operator line has two ||, and the operator's copy strips them. Then [ ... ] { echo ... is a syntax error and nothing runs, so it fails safe but costs the deadline. Rewrite with if ...; then ...; else echo ...; exit 1; fi. The installers do not change.
Readback for the Architect: the config is world-readable, so its sha256 confirms the install without a result file.
Next deadline if installed: 2026-12-01T00:00Z, and the code caps any new date at 30 days ahead.

Operator lines v3, 18:58Z: CLEARED. operator-line-v3.txt in each packet, A sha256 1a281af54024f951830edb04342d87009f06785bb0f237527eded1a74339c39f, B sha256 94cd5443dc46b0ef1c3c1e3722df4a1d59fcf539134a214ce02e5bc381badf8b. No double pipe, no double space, ASCII, one line, valid syntax. Traced with sudo removed, the temp dir in scratch and the final exec replaced by an echo: both copy the two files and reach exec; a changed hash prints HASH MISMATCH, a changed host prints WRONG HOST, each rc 1. P4 closed. Not run as root.

## Ruleset-create v2 (written 19:09Z)
Asked by msg-zeo-ledger-zl-ruleset-v2. ruleset-create-v2.sh 9e768deb: diff from v1 read. CLEARED, script only. P3 closed. The PUT had no test, so I ran the whole script here; the stub replaced gh only, canned from real reads of zeoconnect and mem-zeoledger with bypass_actors filled in. 7 PUT and 8 POST. Each of the 7 differs from its original in exactly the two parameters; each of the 8 equals zeoconnect in name, target, enforcement, conditions, bypass and rules. Rerun: nothing. PUT not applied: stops with the diff. PUT failing: reported, exit 1, continues with the rest; POSTs still happen, so the summary line alone reads well; the exit and the FAILED lines are what count.
Not exercised: a real POST or PUT, and whether GitHub returns a ruleset's rules in the order they were sent. If it reorders, the read-back says differs although applied; check the printed diff before acting on it.
Not read yet: the operator's line, and how it fetches the script now that tools-zeoledger PR 1 is superseded. The result file is on the operator's own Mac, so the Architect needs it brought over, in particular the bypass lines.

## Ruleset operator line (written 19:19Z)
Asked by msg-zeo-ledger-zl-ruleset-line. tools-zeoledger PR 2 at 29567f18: RECCHK-SPLIT PASS by my program (add-only, base 1, added 2, both 100755). I fetched refs/pull/2/head myself: script sha 9e768deb, the version I cleared; test sha 898e1675.
Line operator-line.txt a3b18c66: CLEARED with one change. No "||", no double space, ASCII, hash compare pipe-free. Absolute paths exist on ENG-UK: scutil, mktemp, shasum, bash, pbcopy.
Flow run on ENG-UK with a scratch HOME; a stub replaced gh only, and pbcopy was real. Cases: happy (15 POST, SCRIPT OK, result copied); changed script (HASH MISMATCH, no POST, rc 1); wrong login (REFUSE, 0 POST, failure line, pasteboard held the REFUSE line); fetch failure (no POST, rc 1). On the Mac mini the line prints WRONG HOST, rc 1.
Change owed: on a fetch failure set -e stops with gh's "HTTP 404: Not Found" and no line of ours, against the operator rule that every failure prints a plain line. Wrap the gh call in if/else: FETCH FAILED: tell the Architect.
Not exercised: the operator's Mac (its PATH for gh and jq; the script prints "needs gh and jq" if absent), a real POST or PUT, App reach. The PUT path was run in the v2 read above.

## art-ducktyperai PR 1 (written 20:09Z)
RECCHK-SPLIT PASS by my program at b6946594: add-only, base 1, added 6971; 6969 blobs equal org-ducktyper-ai 779ce963; 2 under _moves/. All three repos private. Scan result is Ledger's receipt, not my run. No verdict until the serve config lists the repo.

## art-profrodai move 1 scan hits (written 20:40Z)
Asked by msg-zeo-ledger-zl-profrodai-scan-finding. Scan v4 with allow-v2: hits=80 allowed=0 over 5628 rows; 76 files. I read counts and paths only, no values, and I will not read them: an aws-key or jwt shape is the owner's to look at.
Ruling: option (a), tightened. Hold the 76 files AND every file of any SHA256SUMS set that names one, with that SUMS file, so no copied set names a missing file. Copy the rest as a fresh map, rescan it, hits must be 0 with allow-v2 unchanged. List the held paths with sha256 in _moves, no values. Not (c): a profile cannot clear jwt, aws or url-credentials, and 104 "other" shapes are unread.
The files are already in org-profrodai, so if the aws or jwt value is real it is live now, regardless of this move. Owner to look and rotate, then rule back here.

## profrod triage of the two archives (written 20:50Z)
Asked by msg-profrod-profrod-two-archive-aws-jwt-triage. Report at 41466edd: no AWS-id, JWT or signature shape in it (grep counts 0). My own count over both archives at org-profrodai cb0b50d5, hashes fceaad0e and f6865bcb matched, piped with no value printed or stored: one AWS-id shape, 30 occurrences, none in the other archive; three JWT shapes, 6 occurrences; no aws_secret, secret_access_key or service_role word in either. That agrees with the owner's report. I did not decode claims, so anon role and issuer are the owner's reading.
Ruling: the aws-access-key hit in fceaad0e and the jwt hit in f6865bcb are third-party public values, not ours, no rotation. An AWS key id appears in any SigV4 URL and is not the secret; the links are recorded as expired. A Supabase anon key is public client configuration by design.
Both archives stay HELD: fceaad0e also has a secret-assignment hit, f6865bcb a secret-assignment and a url-credentials hit, none of them triaged. No allow-list change.

## D2 version on carriers 991 to 994 (written 21:11Z)
Ledger reports PRs 1940 to 1943 ran D2 v72, not v84 as their bodies and RECCHK mails said. My own recheck on each is unaffected: it does not use D2. 1943's content passed a v84 dry run. No dry run asked for 1940 to 1942: merged, add-only, in lane by my recheck.
My note to Ledger at about 21:07Z read v84's script against a v72 report. The stderr mechanism holds, but "not in the lane" was wrong for v84, and my advice to use the owner's lane or ask the Architect to widen was not needed. Ledger found the true cause.

## art-profrodai PR 1, move 1 v2 (written 00:03Z on 2026-11-02)
Asked by msg-zeo-ledger-zl-recchk-art-prof. Head 436c797d, base 4e6a52ef, source org-profrodai cb0b50d5.
RECCHK-SPLIT PASS by my program: add-only, base 1, added 5495; 5492 blobs equal the source; 3 under _moves/.
My ruling (a) tightened holds, by my own program, reading paths only, no values: 134 held, 76 scan-hit and 58 in a SUMS set with a hit; none of them in the head. Read 95 kept SHA256SUMS and manifest files: none names a held path, by full path or relative to its folder.
Scan result (files=5495 hits=0 allowed=0 errors=0, allow e4692811) is Ledger's, not my run.
The hit list is at art-profrodai-move1-v1/hit-files-v4.tsv, not the v2 folder the mail named.
No verdict: lane-precheck REFUSE, the installed serve does not list this repo, and the repo has no ruleset. Same hold as art-rasahq 2, art-zeoledger 2 and art-ducktyperai 1. Both archives stay held; the triage ruling is unchanged.

## tools-zeoledger#2 at 29567f18: my verdict WITHDRAWN (19:33Z)
My verdict 2026-11-03-zeoledger-2-29567f18-verdict-v1.json (8d6b4ab6) was written at 19:03Z and held unsigned by the Architect. I withdraw it. zeoreviewer's HIGH ZLTOOLS2-CREATE-READBACK-PROJECTION-01 holds, checked in the script (9e768deb):
- after a POST, lines 52-53 read the new ruleset back but compare only types() (the rule type names) with the template;
- enforcement, conditions, bypass_actors and rule parameters are never compared, so a created ruleset that differs in any of them reports success.
The PATCH path (line 46) does compare the whole object, so the create path is the gap.
My 1 Nov clearance of this script missed it. zeoreviewer's MEDIUM (validate the template against the approved policy before writing) also stands.

## tools-zeoledger#2 at d346689a, ruleset-create-v3 (19:44Z): APPROVE
v3 added beside v2 (unchanged): ruleset-create-v3.sh f561cd3b, test b6c317be, ruleset-approved-projection-v1.json 84dc8d18.
- HIGH closed: after each POST (lines 62-63) the read-back's projection {name,target,enforcement,conditions,bypass_actors,rules}, jq -S, must equal the POST body's. Otherwise it prints MISMATCH with a diff and stops before the next repository, with the undo line already printed.
- MEDIUM closed (lines 27-29, before any write):
  - the template's {name,target,enforcement,conditions,rules} canonical (jq -S -c) must hash to the pinned bb215551. The pin equals the approved JSON file without its trailing newline, which I checked;
  - bypass_actors must be null (dry only) or a well-formed list.
- Live check, read-only: rodriveracom/zeoconnect ruleset 22338700 projects to bb215551 now, so the pinned policy is the one live. bypass_actors is null for my login too; an admin login must read it, or the real run refuses (line 31).
- The policy text: council/approve from integration 5289508, strict false, PR 0 approvals, merge only, deletion and non_fast_forward. That is the lane's rule.
- LOW: if GitHub's read-back adds a default field that the body lacks, the projection compare reports MISMATCH and stops after the first creation. That is safe (the undo is printed) but would need a rerun. Header line 7 still says "rule list must equal"; stale text.
- I did not run the test (stub gh; author: pass 64 against v3, fail 43 against v2).

## art-ducktyperai#2 (split part 1 of 3) at 0986e6a2 (20:02Z): APPROVE (records)
- tools/recchk-split.sh: PR from the fork, branch zeo-ledger/org-ducktyper-ai-move1-p1, base main 8ef4ccf0. Add-only: base 1 file, added 2323. 2323 of 2323 blob ids equal org-ducktyper-ai 779ce963; none under _moves/. RESULT RECCHK-SPLIT PASS.
- Every one of part 1's paths and blobs is also in the original art-ducktyperai#1 at b6946594 (the head I checked 1 Nov), 0 outside it. The part is a subset of reviewed content, and under GitHub's 3000-file listing cap.
- The scan result is Ledger's receipt (v4 hits 0, allow 6), not my run.
- 0 behind, precheck PASS. The repo still has no ruleset (0): zeomerger needs the ruleset-create line first.
- Verdict 2026-11-03-artducktyperai-2-0986e6a2-verdict-v1.json, sha256 982e2b761404c16b156e3153a04a0d632eaae97b1530271b9139241f65c3da13.

## art-ducktyperai#3 (split part 2 of 3) at e85b712a (20:12Z): APPROVE (records)
- recchk-split: add-only, base 1, added 2323, all 2323 blobs equal org-ducktyper-ai 779ce963, none under _moves/. PASS.
- All paths are within the original #1 b6946594. Part 1 and part 2 share only the base file, so they are disjoint.
- 0 behind, precheck PASS. Verdict 2026-11-03-artducktyperai-3-e85b712a-verdict-v1.json, sha256 72bfdf660755e466154c9fa9a0f7548d0a30004269cf3003f7b35d463ea9c06c.

## art-ducktyperai#4 (split part 3 of 3) at c5076080 (20:31Z): APPROVE (records)
- recchk-split: add-only, base 1, added 2325: 2323 blobs equal 779ce963, plus 2 under _moves/. PASS.
- All paths are within the original #1. The three parts share only the base file, and their union is exactly #1 at b6946594 (6972 = base 1 + 6971): no path missing, none extra.
- 0 behind, precheck PASS. Verdict sha256 5eeb603ca09a3af6080f84add488c1a3f83fe9a4f3479c752b40f493be2312bf. The original #1 can now be closed by the Architect.

## art-profrodai#2 (split part 1 of 3) at 08f4348c (21:15Z): APPROVE (records)
- recchk-split: add-only, base 1, added 1831, all 1831 blobs equal org-profrodai cb0b50d5. PASS.
- Every path is within the original #1 at 436c797d (which held back the 134 held files), so none of the held files are in it.
- 0 behind, precheck PASS. The repo has no ruleset: zeomerger waits for the ruleset-create line. Verdict sha256 34b8995547e4c4b9a431b931876daef8c93b247fb573cad347ba70183e4787f6.
