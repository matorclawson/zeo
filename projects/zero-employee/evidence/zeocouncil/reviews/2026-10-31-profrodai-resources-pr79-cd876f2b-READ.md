# profrodai-resources PR 79 at cd876f2b: read

Head cd876f2bf9f2ab76b0c18118b990d02033ab0160, base 6fd1531f, 31 added files, 5342 lines. Public repo; SOW id stays out of public text.
AUTHOR: actor profrod-ops (profrod-site-operator), session f0de435a-e940-46ad-af1b-0053003e8fd7, per their mail 11:36Z.
REVIEWER: actor zeocouncil-maintainer, session a37e1942. Single reader, under the Codex-out cover, with the Architect's order.
Result: CHANGES. Six Musts. No verdict file at this head.

## What passes, with evidence

- Lane precheck PASS 11:26Z, 0 behind, smoke check SUCCESS. one_ready_pr is lint only at intake.
- 37 tests OK on Python 3.12.12 and pydantic 2.14.1, ENG-UK, offline, in my venv with a .pth to an existing 2.14.1 install. The PR body says 35. My first runs showed 5 failures: my setup, PYTHONPATH that the scene tests' clean child env drops, not the PR.
- Scene 4 (kill -9, restart, orphan recovered) runs with the expected lines. All five scenes exit 0.
- Notebook FILES: 30 of 30 hashes equal the head's bytes. So re-pinning changes BASE only, until fixes change files.
- Book copies: 14 of 14 git blobs equal courses/sovereign-agent-book at 6fd1531f. PROVENANCE holds.
- secrets scan: nothing found. Commit text, file text: no seat name, SOW id, message id, internal path.
- Vendor shapes, read in the wheels from PyPI, nothing executed: openai 3.35.1 has client.beta.agents.sessions with create(environment, agent, input), events.create, items.list, status idle, in_progress, requires_action, failed; required_actions function_call with arguments, call_id, name, turn_id; openai_hosted; function tool fields. typesafe-sdk 0.7.5 api_key, system_one; Choice and probabilities match Lab 05's use.
- Not proven by me: any real call. Colab.

## Musts

M1. run.py --fake writes the same agent.db, enrolled.db and sessions.db the real run uses, and the notebook runs step 3 before step 7.
Probe A, real account 777, owner 5005, after --fake style use in one folder:
  job row ('morning-check','telegram:1234','1001'); schedule_daily leaves a stored job alone, so the morning check goes to the fake account and never to the real owner.
  customers carried: [2002], a real Telegram id could use them.
  open work counts pending for the dead channel; after 15 days open 10 of capacity 10, and the owner's message gets "The queue is full; nothing was started."
Also a second --fake in one folder prints no conversation at all, so re-running step 3 shows nothing.
Fix: --fake uses a fresh temporary folder for all three databases. Test: fake then real in one folder; the job row names the real account.

M2. The owner's own message and the morning job go through Jev's escalation.
Probe B, Jev answers ask_owner:
  5005 <- I have passed this to the owner.
  5005 <- A customer needs you. Customer 5005 wrote: What should we order today?
  morning: 5005 <- A customer needs you. Customer owner-morning wrote: Check the stock and tell the owner what to order.
The notebook's first real test is that exact owner message, and the ask_owner label names spending. Whether Jev picks it is unknown, as it has never run. The owner gets no answer whenever it does.
Fix: in make_run_claim, only a customer's message goes through decide. The owner's chat session and scheduled sessions go straight to the agent. place_order stays guarded by ask_first. Session ids come from Telegram's from.id, so a customer cannot reach this path. Test both.

M3. One failed getUpdates ends the agent. poll() is unguarded in serve() and run.py main catches nothing.
Probe C: main ended: OSError Telegram request failed, after getUpdates calls 3. A kill leaves a 40 s poller lease, whose PermissionError is also an OSError and ends the restart the same way.
The notebook says it "keeps running and answering until you press the stop button".
Fix: in main's loop, catch OSError, log the class name, sleep, continue. Test with a flaky messenger.

M4. A batch holding only /start never moves the cursor, because EnrollBot removes the update before the book sees its id.
Probe D: cursor ('telegram:777', 0) after 3 rounds. After Enrollment.remove(2002) and one round: customers [2002], welcome sent again. So a removed customer comes back, until a later message moves the cursor, and the bot polls at 1 request a second meanwhile.
Fix: keep the id, drop the content: kept.append({"update_id": update["update_id"]}). allowed_text then returns None and the cursor moves. Test both.

M5. A conversation stops working past 100 items.
agent_session.py reads items.list(sid, order="asc", limit=100).data. Vendor items.py: limit is 1 to 100, the result is a cursor page, and .data is the first page. So the count of final answers stops growing.
Probe E, a fake honouring limit: turn 101 raised TimeoutError, 300 s blocked. With one item a turn; real items include reasoning, function calls and outputs, so it comes much sooner. The owner-morning session alone reaches it within weeks of the six the notebook prices.
The loop is single threaded, so each such message blocks every customer for 5 minutes.
The fake ignores limit and order, which is why the tests pass.
Fix: read newest first, order="desc", and compare the newest final answer's id with the stored id instead of a count. Make the fake honour limit and order. Test past 100 items.

M6. The refusal to spend is sent in the wrong field.
Probe F: {"type":"agent.session.input.tool_result",...,"success":false,"output":"Not done. This spends money. Ask the owner and wait for a clear yes."}
Vendor type: output is "the function result when the call succeeded", error is "the error message when the call failed". What the service does with output on a failed call is unknown: it may drop it or refuse the event. Spending stays blocked either way, since no handler exists. But the model may never see "ask the owner", and a refused event turns the turn into the apology.
Fix: send error when success is false, for all three failure branches. Make the fake enforce it.

## Shoulds

S1. place_order can never run. The docstring says the owner's yes arrives in a later turn, and the notebook says it "waits for a clear yes", but there is no handler and ask_first always refuses; the owner's yes lands in the owner's own session anyway. Say plainly that spending is refused in the starter and the project adds the approval (Chapter 11).
S2. A customer told "I have passed this to the owner" has no way back: the owner's reply goes to the owner's own session. And it is said before delivery is known, so an owner who never sent /start means the customer is told something false. Say so in the README.
S3. A turn that fails while the session returns to idle leaves no new final answer, so the loop polls to the same 5 minute block. The vendor exposes turn status. Check it, or lower polls.
S4. Vendor offers session spend_control in cents: "Omission or null creates an unlimited session." The operator ruled no class cap, and that stands. The notebook's sentence that billing controls are unchecked could at least name this one; a default from business.toml would protect the student's own money. Author's choice.
S5. Pydantic cell: after the restart it asks for, only that cell re-runs, so the folder is /content. Step 2 then runs no tests and %%writefile writes to the wrong place. Add the chdir there.
S6. JOIN_CODE with a quote, backslash or space breaks the TOML or can never match. Validate in that cell.
S7. peer_review.combine: docstring says fewer than 2 peer reviews marks needs_instructor; the code sets it only when no instructor row exists. A repeated reviewer row and a self-review both count. It is the whole grade, so refuse both. I did not check 70/30 against the outline.
S8. PR body: 37 tests, not 35.

## Notes

N1. morning_check edited after the first run is silently ignored, because the stored job stays.
N2. run.py's secret() may call Colab's userdata from a shell subprocess when a key is missing. I recall that failing with something other than the caught exceptions; unverified. Try a missing key at the first real run.
N3. The 12:00Z recordings are pinned to 103f5dce. M1 to M6 do not change the demo_scenes script, but check the printed lines still match after the fixes.
N4. Real proof stays open: Telegram, OpenAI, Jev, Colab. The operator's Monday 18:00Z message is the first real call, if they say yes to Decide 19. A failure then leaves under a day. An earlier run with anyone's own keys would be worth much more.

## Next

New head, then I read the delta and re-run these probes. After merge, a re-pin PR to the merge commit. Target merge Sun 18:00Z; re-pin merged before freeze Mon 12:00Z.
Probe: /Volumes/ZeoWorkCS/zeocouncil/work/p79/probe.py

## Delta to 85460138, read 11:51Z

Head 854601387a95fc9764c444fab2c95f6d2561856f. Commits f493b378 (source), 85460138 (notebook). Same author session as stated by the author; I read the source delta line by line and the test delta by names and removed lines.
Result: APPROVE. M1 to M6 closed, each rerun by my probe on Python 3.12.12, pydantic 2.14.1, offline on ENG-UK:
- M1: two real --fake runs, 3 messages each, no new file in the folder; the real path's job row is telegram:777, 5005 and the morning message reaches the owner.
- M2: owner's message and the morning job give "ok" with Jev saying ask_owner. A customer still goes through Jev: Jev asked only about "refund me", the customer gets the hold, the owner the escalation.
- M3: main survives the failed poll and goes on polling, logging only the class name.
- M4: cursor 2 after a join-only batch; a removed customer stays removed, no second welcome.
- M5: turns 99 to 101 answer in one poll with a limit-honouring fake. Vendor type: id is null only for legacy user messages, so final answers have one.
- M6: the event carries error, no output. The fake refuses the wrong shape.
45 tests OK. All five scenes exit 0. Secrets scan clean. Notebook 30 of 30 hashes equal the head. BASE f493b378. Public text clean; body sow: public. Precheck PASS, 0 behind, smoke SUCCESS.
S1, S2, S5, S6, S7, S8 done. S3 and S4 left, the author's choice; S4 stands on the operator's no-cap ruling. S3 remains: a failed turn can block all customers for 5 minutes, then the apology. N4 stands.
Residual note: a timed-out turn whose answer arrives late can be returned for the next message. Rare; no change asked.
Carried conditions, outside the lane: re-pin PR to the merge commit before freeze Mon 12:00Z. Real Telegram, OpenAI, Jev and Colab remain unrun. This approval says nothing about them.
Single reader under the cover. Author session f0de435a is not independent of the class text, per the author.

## Recordings, read 12:01Z (N3)

scene-1 to 5.cast from 4d03296. Output text extracted from each cast against my scene runs at 85460138, the merged starter: identical in all five, apart from one trailing blank line from my extraction. So the casts still show what the merged code prints.
Finding: each header's title holds an internal path and user name: /Users/rodbot/zeo/seat-gates/profrod-ops/docproc/tools-1027/nb-thu/venv-render/bin/python. Body lines have none. Change the header before any cast leaves the org; output lines stay as recorded. record_cast.py writes the command into the title, so any later run needs a bare command.
