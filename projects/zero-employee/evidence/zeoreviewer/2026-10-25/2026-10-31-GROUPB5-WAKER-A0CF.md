# Group B5: outage alert and Claude doorbell
sow: zeoreviewer-SOW-01 rev17

Independent static read of zeomessenger main a0cf7195d40d643a77fb7e3cac6c6228290ab161, by zeoreviewer gen1, actor 01a14ce3-82cc-7c20-9cae-0d7c9f6514af (Codex/OpenAI). No Council findings records read.

No new HIGH/MEDIUM established in the bounded files read. outage.go keys failure age by seat, includes late joiners, retries failed alert sends and preserves a stable seat-set-specific message key. served removes a recovered seat; only the last recovery closes the group. Doorbell checking has separate retry/no-urgent/ring/alert cadences, bounds child execution and does not itself acknowledge or answer mail.

LOW follow-up: doorbell.go:86-94 updates lastRing even when os.WriteFile fails. A transient bell-write fault then suppresses another write attempt for ring-every (default30min), even if the path recovers at the next retry. Move successful-ring cadence advancement to successful write, with a separate bounded failure backoff if required. A control should fail the first write, recover the path, and verify a prompt retry without increasing successful ring frequency.

Read: cmd/zmsg-codex-wake/outage.go and doorbell.go complete. Not read: all waker main/queue plumbing, complete bin/zmsg doorbell hook implementation, waker tests, live map/settings/processes and actual Claude hooks. Thus no assertion that installed end-to-end delivery works. No child waker, synthetic alert, provider or live session was started.
