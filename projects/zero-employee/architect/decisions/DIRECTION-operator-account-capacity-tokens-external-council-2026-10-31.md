# Account capacity and sign-in: brief for the external councils

Written by the Architect, 31 Oct 2026, 14:15 UTC, for the operator to hand over. Each zip holds one project, this page, that project's part in YOUR-PART.md, and the measured facts in data/. The projects are separate zips so separate councils can work on them; the seams between them are defined here. Where this page and the code disagree, the code is right and we want to hear about it.

## His words, 31 Oct, about 14:11 UTC

> we reset the limit as we had a reset available in openai, we still have 1 account that is 100 in openai, 1 account that is 200 in openai, and 3 accounts that are 200 or ultra in anthropic. What we need here is likely through zeoconnect is that i provide login tokens for all our accounts, and then this way something can monitor its usage and we can know where we still have capacity, etc. Who should own that? Zeoruntime? or Zeocontrolling? Identify how this could be made, and once you have decided, zip the corresponding projects separately and i'll give them to the external councils to build that

> because once we have that, we can see: "account will run out of weekly quota by tonight, we need to swap accounts, etc" and ideally, we inject those login tokens to the respective pomar such that i don't have to go and login myself manually

## Why this matters

He runs about fifty AI seats, 36 on Codex and 15 on Claude. On 29 Oct at 19:58 UTC the weekly allowance of the shared OpenAI account hit 100%. The seats then spent 43,311 prepaid credits in 35.5 hours, and the balance reached zero on 31 Oct at 07:27. Every Codex seat stopped. Nothing reported the credit spending at all, and the stop went unseen for over an hour. The waker kept counting refused seats as served, and the organisation chart showed them as idle and wakeable. After a reset at 13:56 the same day, the first 9 minutes used 2% of the week. Details are in data/.

**The test:** he sees "account X runs out tonight, move these seats to account Y", answers with one press, and the seats move without him signing in anywhere.

## The decision: who owns what

| Part | Owner | Why |
|---|---|---|
| Login tokens: enrolment, custody, refresh, revocation | **ZEOconnect** | It already holds every other credential, with envelope custody where plaintext is usable only inside a dispatch (`app/custody`). Standing rule: keys live in ZEOconnect, and every other service asks it. |
| Capacity: accounts, forecast, which seat is on which account, the swap | **zeoruntime** | It already has this: `internal/lifecycle/capacity*.go`, `cmd/zeo/capacity.go`, `docs/continuous-capacity-operations.md` and its corrections. Account policies, credential epochs, trend forecast with lead time and reserve, prepared handovers. It runs the seats, so only it can move them. |
| Receiving a sign-in in a seat's environment | **pomar** | Each environment has its own credentials. `cmd/pomar-agent-login` and `POST /v1/login` are today's route, by hand. |
| Cost and reporting: spend per seat, per account, history | **zeocontrolling** | It observes and reports; its README says it does not dispatch or change priorities. It holds no credentials and must not start to. Its current meter reads session logs on one Mac and is a stopgap. |
| What he sees and presses | **zeoapp** | The app is the one place he looks. The press is an instruction; authority stays with ZEOconnect. |

So the answer to his question: **zeoruntime owns capacity and the swap; zeocontrolling only reports**. Tell us if you think that is wrong.

## What exists today, and the gap

- **zeoruntime's capacity code was built in September, and the service does not answer on the Mac mini today** (`zeo capacity status`: connection refused, 31 Oct). Find out why: unfinished, unbound or simply off. Do not assume it works.
- It ingests from Codex app-server `account/rateLimits/updated` and from the Claude statusline. Our seats mostly run Codex's terminal interface, in tmux, not through that app-server. The session logs do carry `token_count` events with `rate_limits`: see data/.
- **An idle account produces no telemetry.** That is why he wants tokens. How to read usage of an account no seat is using is the first thing to find out.
- All 36 Codex seats share one `~/.codex` on one Mac user, so they share one account. Moving one seat needs its own home or environment. Pomar's own seat is on a different account, on another machine.

## Rules we wrote earlier that this collides with

You must face these, not route around them. Propose the change and say what it costs. He asked for injection, so "it is forbidden by the docs" is not a sufficient answer.

1. **pomar `docs/agent-environments.md` and `docs/codex-seats.md`:** host credential caches are never copied in; sign-in happens inside the guest by device code; a credential is never copied from another seat. **pomar `AGENTS.md`:** never put a credential in a job's command, inputs or environment.
2. **zeoruntime `docs/continuous-capacity-operations.md`:** no scraping of undocumented account endpoints. A new account is a new credential epoch and needs fresh provider sessions; an old one cannot silently become another.
3. **zeoruntime corrections v1:** automatic work resumption is mechanically refused, pending durable authority. A swap that resumes work must say where that authority comes from.
4. **Refusals:** seats do not switch identities, tools or actors to evade a refusal. A swap must be his standing decision, carried out by Runtime, never a seat's own move.

## How we think it could be built, in order

Change this if you find better. Each slice must be useful alone.

1. **See.** Every account known by an alias, with weekly and short-window percent, reset time, credits, observation time and forecast. Unknown stays unknown. Uses telemetry that already exists. No tokens. An alarm in the app: "account runs out by tonight".
2. **Hold.** He enrols each account in ZEOconnect from a page, without any model reading it. Custody, refresh, revocation, audit. Nothing is delivered yet.
3. **See idle accounts.** Usage of an unused account read using the held login, by a documented route, or by the smallest possible real session if there is none. Say which and what it costs.
4. **Deliver.** A login reaches one named seat environment over an owner-only channel: not as a job input, argument, environment variable or log line. Its use is recorded. Revocation works.
5. **Swap, on his press.** The app card names the seats and the target account. Runtime stops each at a safe point, binds the new account, new epoch, fresh session, resumes, and reports per seat.
6. **Swap, by standing rule.** Automatic only under limits he sets, with a dated ruling. Last.

## Questions we want answered, with evidence

1. **Provider terms. Answer first, and with links to the current text.** Are these allowed for each provider: holding a subscription login in our own service; moving it between machines; several subscriptions under one organisation; moving work between them when one runs out? We do not know, and he should know before relying on this. If something is not allowed, say so plainly and give the allowed alternative, such as API keys with an organisation budget or an enterprise plan. Do not design around a prohibition.
2. **Token mechanics.** What exactly is a login for Codex and for Claude Code, on macOS and Linux (file, Keychain)? How long does it live? Do refresh tokens rotate? If two holders share one, does one get logged out? Can one custodian refresh and hand out short-lived access? How does "one account, 36 seats" behave?
3. **Documented usage reads.** Which official routes report quota for a subscription account, for each provider? What is undocumented?
4. **What a seat can read.** An agent can usually read files its own process can read, so a delivered login may be readable by the model. What is the real exposure, and what can be done short of a proxy? Would a credential-injecting proxy be better than delivering tokens at all?
5. **Is parking part of this?** One seat costs far more than another. Does account placement replace the need to limit waking, or add to it?

## Rules that hold

- **No model ever sees a token:** not in chat, mail, logs, tests, screenshots or argv. "A password must not be typed where a model reads it."
- **Telemetry is never authority.** Observing a percentage proves nothing about who is signed in. Keep runtime's rule: tokens, emails and transcripts are discarded from quota payloads.
- **Honest about time and state.** Observation time shown, stale and unknown are distinct, and missing is never zero. Never sum one account's percentage across seats.
- **Accepting and spending are his.** Buying credits, adding accounts and standing rules are his acts. The app's press is an instruction until ZEOconnect sign-in exists; that sign-in does not exist yet.
- **Tests:** no live provider calls, no real tokens, fakes only. Do not log in to anything.
- **No Docker.** New dependencies: list each with its reason; we approve one at a time.
- **One format.** Cards are zeocore's typed JSON; no consumer defines its own card shape.
- **Do not run or copy** anything in these repositories against real systems.

## How your work comes back

A zip with small commit series per project, in the order above, with what you ran and what you could not run. The seam between projects goes first: if you are doing only one project, state exactly what you need from the others, as an interface. Each owning seat lands it through its own gate, independent review and signature. Nothing is deployed by you.

## The seam, as a first proposal

- **ZEOconnect to Runtime:** "deliver login of account alias A to environment E, operation id O". Authorised by ZEOconnect at action time. Runtime never stores it.
- **Runtime to Pomar:** owner-only socket, one operation with a journal, the same idempotency approach as `pomar-agent-login`. Result: authenticated or not, never the credential.
- **Runtime to Controlling and the app:** the status record, read-only, with observed and collected times.
- **App to Runtime:** the press, through the operator answer route zeomessenger is designing (an instruction with receipts), never a direct action.
