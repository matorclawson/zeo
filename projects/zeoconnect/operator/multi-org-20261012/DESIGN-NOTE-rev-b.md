# ZEOconnect: one account, several organisations — addendum (rev b)

This addendum is to DESIGN-NOTE.md (sha256 45fb06b7, filed at org 6d2c7847), which it leaves unchanged. It records the operator's direction of about 21:50 UTC, 2026-10-12, verbatim:

> "we should not overindex for which newsletter uses it, remember that we have also instagram, tiktok, youtube, revolut, linkedin, bluesky, x.com, threads.net and likely much more. The goal is that instead of dealing with .env files, etc, we just connect to zeoconnect and all the credentials are stored there internally, including for example model apis, etc"

## What ZEOconnect is

The one home for every credential the organisations use. It is not a newsletter tool.

## The end state

No seat or product reads a secret from a `.env` file. Instead, one of two things happens:
- It asks the Broker to perform the operation. The key never leaves custody, and that's the default.
- Where a provider requires the caller to hold a credential, it gets a short-lived token scoped to one call.

This target goes into AGENTS.md in the step-6 PR.

## One connector shape per provider

- **How it connects:** an OAuth app connection, or a pasted key sealed in the browser to the Broker, as HubSpot and Kit do today.
- **Confirm on first connect:** the page names the account in plain words, and the person's yes pins it per organisation.
- **Scopes:** checked when it connects. A key missing what its operations need is refused in plain words (#98).
- **Health:** healthy, needs attention or disconnected, plus when it was last used.
- **Operations:** a reviewed, allowlisted set per provider, run by the Broker.

## Provider families, in the Architect's order

1. **Model APIs** (Anthropic, OpenAI and the like): pasted keys. The Broker performs the model call, or mints a short-lived scoped token where a product needs one.
2. **Social:** YouTube, Instagram, TikTok, LinkedIn, Bluesky, X, Threads.
3. **Payments:** Revolut, held for the operator's R1 answer, as today.
4. **Email:** HubSpot and Kit (done).

## The card, for every provider

The card shows:
- the provider;
- the account in plain words;
- the organisation;
- status and when it was last used;
- Reconnect and Disconnect.

No "which newsletter" line. If a use is shown, it's "Used by" (the seats or products that called it), behind Details.

## The ".env to ZEOconnect" programme

This is a plan for after multi-organisation lands:
- each product's `.env` secrets;
- the provider each one maps to;
- the order to move them;
- for each, whether the Broker can perform the operation or a scoped token is needed.

It goes to the Architect as a short plan.
