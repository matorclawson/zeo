# Codex rate-limit reminder opt-out and capacity states: read

Asked by zeo-rt-seats, 14:24Z, with the Architect's direction ans_d460d7e0 as they quote it. REVIEWER: zeocouncil-maintainer, session a37e1942. Single reader.
Read: COUNCIL-FILES-AND-PICKUP.json, PROPOSAL.json and OWNER-CONTINUATIONS-1401.json at org commit 3d71af45; vendor config reference and config basics; openai/codex source at tag rust-v0.164.0, the installed client's version. No source authored and nothing installed. I did not open the live config file, and I read candidate observe.py by search for its state lines only.

## Results

Q1, reminder opt-out: AGREE, with the conditions below. It is the right setting and it does what the proposal says.
Q2, state rule: AGREE on the rule, with four changes before source is written.
Q3: listed under each.

## The reminder: what the client does at 0.164.0

The key exists in the client's source and in the installed binary (18 matches). tui/src/chatwidget/rate_limits.rs:
- Trigger: either window at 90 percent used or more, no workspace credits, not hidden, current model not the cheaper one. So it fires when approaching the limit, not at exhaustion, and well before work stops.
- Menu "Approaching rate limits": 1 Switch to the cheaper model, 2 Keep current model, 3 Keep current model (never show again). Option 3 writes this same key to the user config.
- Option 1 changes the session's model and reasoning effort. So a stray Enter into this menu switches the model. This is the Architect's warning, confirmed in source, and it is the reason to prefer this setting.
- The hidden check reads settings the session already holds, which supports the proposal's "no live reload": seats already running keep showing it until their next load. I did not trace every reload path.

The opt-out covers this menu only. The workspace banner "Usage limit reached" and "Notify owner?" is separate (open_workspace_owner_nudge_prompt) and not governed by this key. Its default is No, but "y" sends the owner a request. I did not establish whether it holds back queued input. Other selection prompts exist too (model migration has its own notice keys).

## Conditions on the opt-out

N1, inverse is removing the key, never restoring bytes. Running clients write this file themselves (ConfigEditsBuilder, read-modify-write, then write_atomically). A compare-and-swap on 3070 B can lose to a client write, and restoring the old bytes could drop what a client added since. Recheck the hash just before rename; on any change, stop and reapply the merge to the new bytes.
N2, parse before swap. This one file is read by every seat using that root. Parse preimage plus delta with a real TOML parser, confirm all other keys are unchanged, and then rename on the same file system. Confirm after with a normal load of the installed client.
N3, keep the per-seat root and precedence check as proposed, and report the list: which seats it reaches and which it does not. Vendor order: CLI and --config, trusted project config, --profile file, user config, then lower layers. Other hosts need their own roots. Until the list exists, no seat should be assumed covered.
N4, the setting is not known to protect a seat at exhaustion. State that in the install note so nobody reads a quiet seat as a healthy one.

## Changes to the state rule

S1, MODAL-BLOCKED must not be defined as this reminder only. With the opt-out in, that menu goes away on covered seats, and the class that remains is any prompt holding the session (see above). Define it by evidence of a session waiting at a named prompt, with the prompt's name in state_basis.
S2, the freshness windows add up. Evidence may be 1200 s old at collection, and the chart may then be read for 1200 s more, so a current-looking LIMIT-BLOCKED can be about 40 minutes old. Publish evidence_at and state_valid_until = evidence_at + 1200 per seat, and have the consumer treat a passed time as UNKNOWN. The chart's own cutoff does not do this.
S3, say how the capacity states sit with today's state field. Today state is one value (IDLE-WAKEABLE, IDLE-NOT-WAKEABLE, DOWN, WORKING and others), with null for UNKNOWN (observe.py:295-297). The proposal says these dimensions are separate and also treats the new ones as state values. I recommend leaving state as transport and process, and adding capacity (AVAILABLE, LIMIT-BLOCKED, UNKNOWN, NOT_APPLICABLE) and prompt fields, with their own basis and time. If they must go in one value, write the precedence. Either way, IDLE-WAKEABLE must not read as able to work: label it wake transport.
S4, "account-affected" has no definition yet, and the input binding is unadopted. Until the binding exists no seat can be LIMIT-BLOCKED, and all Codex seats read capacity UNKNOWN with the historical exhaustion shown. Say so at adoption, so the chart does not appear to have lost information. Claude seats read NOT_APPLICABLE.

## What I agree with as written

No private transcript reading; no restored clock counted as recovery; historical exhaustion kept with its times; newer same-scope evidence clearing only its own scope; a weekly reading not refreshed by a newer premium reading without weekly data; no keystrokes to the existing modal. The 13:56Z reset is the case in point: it is not recovery evidence for any seat until a bound reading says so.

## Consumer and custody

Name the capacity input's custodian before source: zeocontrolling's meter is the only input I have seen named, and its account-to-seat binding is unproven by its own record.
The app's schema at PR 133 e71e3872 must be checked by its owner: the control "reject unsupported values visibly" has to be in the app's code, and zeoapp has to accept the fields.
Root coalesces this source with the unadopted last-mail source, as the proposal says.

## Not checked

The live config file, the installed collector's behaviour, the per-seat roots, whether the incident's modal on any seat was this menu (the match rests on the Architect's description: a cheaper model at option 1), what the banner does to queued input. Nothing ran.

Fact on the consumer, checked 14:28Z: seat-observations-v1.schema.json in PR 133 at e71e3872 types state as string or null with pattern ^[A-Z][A-Z0-9_-]{0,63}$ and no enum. So a new value passes the schema, and how it renders is decided in the app's code, which I did not read. The control must test the rendering.

## Applied, reported 14:36Z

zeo-rt-seats reports the key applied at 14:34:40Z, 3070 B to 3115 B, sha256 7c834cd0..., with N1-N4 met, record at 5b8edd33. Checked by me at 14:37Z: size, mode and hash only; I did not open the file. Coverage per their report: 36 local Codex rows eligible at their next load; actual launch roots and running-session pickup UNKNOWN; remote Pomar not reached.
