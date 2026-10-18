---
sow: local-dev-resilience
project: profrod-site
rev: a
n: 1
schema_rev: 17
incarnation: e0c27012
created: 2026-08-20
updated: 2026-08-20
supersedes: none
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodbot-desktop
last_head_sow_repo: 3ed843e41bc7e5ed0916227fd9cef5ecfc5f1db1
last_head_work_repo: 6ddf3e5992cec31819ae3cb7ac8da346b4d5bd7f
done_when: "part A only in this rev: npx playwright open http://localhost:8080/ after `npm run dev` with no .env -> page console shows the AuthProvider uncaught error and the screenshot shows blank body between nav and footer. Parts B/C remain open, tracked in restaufwand below."
restaufwand: "3 items left: (B) fail-open browserClient.ts + error-boundary + dev-mode signal + prod-build-time env check, audit all @supabase/* call sites; (C) choose and stand up local Supabase dev stack, wire migrations, update .env.example; (Makefile) pre-flight checks on make dev/build. Rev a (this filing) closes 0 of 3 — trend is UNDECLARED until rev b."
abweichung: none
ledger:
  - claim: root-cause-of-blank-render-confirmed
    state: FINDING
    commit: profrod-site@6ddf3e5992cec31819ae3cb7ac8da346b4d5bd7f
    check: "node probe.mjs http://localhost:8080/ (Playwright, headless Chromium, against a live `npm run dev` with no .env present) -> page.on('pageerror') fires 'Error: getSupabaseBrowserClient: PUBLIC_SUPABASE_URL and PUBLIC_SUPABASE_ANON_KEY must both be set' thrown at src/lib/supabase/browserClient.ts:44, called from src/contexts/auth/AuthProvider.tsx:34 inside a useEffect; console carries React's own 'An error occurred in the <AuthProvider> component. Consider adding an error boundary' warning; full-page screenshot shows nav+footer with a blank gap where main content should be, reproducing the operator's report exactly. Reproduced twice, byte-identical stack trace both runs (deterministic, not flaky)."
    gate: "none — recon/reproduction finding, no code changed this rev; the check IS the gate for a FINDING per sow-authoring-SKILL.md's own FINDING semantics"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW — local-dev-resilience — Rev a (SOW-1: root cause of the blank render, confirmed by reproduction)

Cites `profrodai/RULING-068` (binding, cited here to close the open-bind per `zeo --inbox`'s report).
Also binds per `zeo --inbox`: `RULING-045`, `RULING-200`, `RULING-038`, `RULING-039`, `RULING-041`,
`RULING-042`, `RULING-043`, `RULING-046`, `RULING-025`, `RULING-019`, `RULING-013`, `RULING-014`,
`RULING-017`, `RULING-002`, `RULING-003`, `RULING-001` — enumerated via the flat-counter duty (both
`ruling/` and `projects/profrod-site/ruling/`), none of which changes this session's scope; noted for
the record, not re-litigated here.

## 0 — Boot notes, for the record

`roles/BOOT-LITTLE-CLAUDE.md` **is absent from disk** in this checkout of `profrodai/org`, confirmed
directly (`test -f roles/BOOT-LITTLE-CLAUDE.md` fails) — matching the drift a prior stream flagged
tonight. Per the spawn brief's own contingency, I read `claude-md/CLAUDE.md` in full,
`roles/BOOT-SUPPLEMENT-PROFRODAI-STREAMS.md` in full, and `roles/TOOL-RUNBOOK.md` in full as my
coverage instead. I am not fabricating the missing file's content and am not treating its absence as
resolved — it is a live gap for Master to re-derive (per the boot supplement's own §0, the file is
inherited/mechanically overwritten and this corpus's re-derivation apparently has not restored it, or
never has on this host). Flagging, not fixing — outside this stream's scope.

`zeo --locate local-dev-resilience` confirmed no chain dir existed before this filing (`NO CHAIN DIR
named 'local-dev-resilience' under any <project>/sow/`) — this is genuinely `n: 1`, genesis of the
chain, `supersedes: none`.

## 1 — What I did NOT assume, per the charter's own s0

RULING-068 s0 is explicit that `src/lib/auth/resolveSession.ts`'s own doc comment ("fails open to
SIGNED_OUT... never throws") appears, on read alone, to be honored by its first branch
(`if (!url || !anonKey) return SIGNED_OUT`) — and that this means the operator's hypothesis
(missing Supabase env causes the blank render) is **not yet confirmed as the mechanism**, even though
the *symptom* (missing env) may still turn out to be the right ingredient via a different path. I did
not start from "the operator was right" or "the operator was wrong" — I reproduced the actual failure
first, per CLAUDE.md §3's charter-cause-is-an-instrument rule.

## 2 — Reproduction, in order

**Environment state confirmed, not assumed:** `test -f .env` in `/Users/rodbot/code/profrodai/profrod-site`
returns false — **no `.env` file exists in this checkout at all.** `.env.example` exists and documents
six `SUPABASE_*`/`PUBLIC_SUPABASE_*` vars (grepped, not read from any secret file). I did not attempt
to read `.env` (it does not exist) and did not ask the operator whether specific vars are set,
because their absence here is total and unambiguous — there is no partial-config case to disambiguate
in this checkout.

**Step 1 — `npm run dev`, full server log captured.** Astro started clean: `astro v5.7.14 ready in
369 ms`, no startup errors, `[content] Synced content`, listening on `:8080`. The only non-routine
line in the whole server log across the session was a benign content warning (`Course profrodVariant
"act-ready-to-work" is not a known Prof Rod pose; using "seedling".`), unrelated to auth/Supabase.
Every request the server handled returned `[200] / 1128ms` — **the server never errors, never
5xx's, never logs anything about missing Supabase env.** This is itself a finding: the server-side
path is silent about the misconfiguration, exactly as `resolveSession.ts`'s comment claims, and
exactly as RULING-068 s0 predicted needed independent verification.

**Step 2 — `curl` the actual HTTP response.** `GET http://localhost:8080/` → `200 OK`, `content-type:
text/html`, body 391,493 bytes / 8,610 lines. The **raw SSR HTML is NOT truncated and NOT a bare
footer** — it contains the full homepage markup: nav, hero, article cards (real content, e.g. the
"Multi-Agent Project With Zero-Employee" article blurb), the `<main id="main-content">` wrapper from
`src/layouts/BaseLayout.astro:100-103`, and the footer/newsletter form. **This ruled out a pure SSR
throw or a truncated build** — the server-rendered document is structurally complete. This is why
part 3 (browser-level check) was necessary rather than optional: a curl-only investigation would have
concluded "no bug," which would have been wrong.

**Step 3 — real browser check (Playwright, headless Chromium, `playwright@1.62.1` installed into the
scratchpad since the repo carries no browser-automation devDependency).** Loaded `http://localhost:8080/`,
waited for `networkidle` + 2s settle (past hydration), then read `document.body.children`,
`main.innerText`, console messages, and `page.on('pageerror')`.

Confirmed, byte-for-byte reproducible across two independent runs:
```
[warning] An error occurred in the <AuthProvider> component. Consider adding an error boundary
  to your tree to customize error handling behavior.

[pageerror] Error: getSupabaseBrowserClient: PUBLIC_SUPABASE_URL and PUBLIC_SUPABASE_ANON_KEY
  must both be set (see .env.example). This client is anon-key and browser-only.
    at getSupabaseBrowserClient (http://localhost:8080/src/lib/supabase/browserClient.ts:8:11)
    at http://localhost:8080/src/contexts/auth/AuthProvider.tsx:34:22
    at commitHookPassiveMountEffects (...)
```
`main.innerText` was empty; `main.innerHTML.length` was 24,224 (the pre-hydration static markup is
still IN the DOM but not visually painted as text — consistent with React 19 tearing down the failed
subtree's visible output after the passive-effect throw). A full-page screenshot
(`homepage-after-hydration.png`, retained in this session's scratchpad, not committed — a reproduction
artifact, not a durable record) shows exactly the operator's report: nav renders at the top, a large
blank gap where the homepage body should be, then the footer, then the cookie-consent dialog. **This
is a pixel-exact match to "renders only the footer."**

## 3 — Root cause, confirmed with file:line

1. No `.env` in this checkout → `import.meta.env.PUBLIC_SUPABASE_URL` and
   `..._ANON_KEY` are both `undefined` in the browser bundle (Vite only exposes `PUBLIC_`-prefixed
   vars to client code, confirmed by `browserClient.ts`'s own doc comment and Astro's documented
   default).
2. `src/lib/supabase/browserClient.ts:38-47` (`getSupabaseBrowserClient`) **deliberately throws** a
   real `Error` when either var is missing — by explicit design, per its own doc comment ("Throws a
   descriptive error rather than constructing a client against an empty URL/key"). This is the
   **opposite** fail-open discipline from `resolveSession.ts`'s server-side path.
3. `src/contexts/auth/AuthProvider.tsx:34` calls `getSupabaseBrowserClient()` synchronously inside a
   `useEffect` (`supabase.auth.getSession().then(...)` is preceded by the client construction that
   throws before any `.then` runs).
4. `AuthProvider` wraps essentially the whole island tree via `src/components/IslandProviders.tsx:34-42`
   (`<MotionFeatures><AuthProvider><SubscriberGateProvider>{children}</SubscriberGateProvider></AuthProvider></MotionFeatures>`),
   and **no error boundary exists anywhere above it** (grepped for `componentDidCatch`/`ErrorBoundary`
   in `src/` — none found wrapping this tree; React 19's own console warning confirms this directly:
   "Consider adding an error boundary to your tree").
5. With no boundary, React unmounts the failing subtree's committed output. Since `IndexPageIsland`
   (and by the same construction, any other page's client-hydrated island content) mounts through
   this exact provider chain, the entire interactive/content body of the page disappears from the
   live DOM after hydration — while the static Astro chrome (`Navigation.astro`, `SiteChrome.astro`
   footer) is NOT part of the React tree and survives untouched. That is the entire mechanism of
   "renders only the footer."

**This is a client-side failure, not the server-side path RULING-068 s0 flagged as unconfirmed.**
`resolveSession.ts`'s "never throws" comment is TRUE for the one path it governs (verified
behaviorally here, not just read — see part 4) and is **irrelevant to this bug**: the actual break is
several files away, in `browserClient.ts`, which throws by explicit design and was never audited
against the fail-open discipline the operator actually needs in dev.

## 4 — `resolveSession`'s own "never throws" claim, verified behaviorally (not just read)

Per RULING-068 (B)'s explicit instruction not to trust the comment, I did not stop at reading
`resolveSession.ts`. The Playwright run above exercises the real server-side request path for every
page load (the middleware runs on every request, per its own doc comment), with zero `.env` present —
the exact "no Supabase env configured" case the comment claims to handle. **Every server response
was `200`, none `500`; the server log never printed an unhandled rejection or stack trace.** That is
direct behavioral confirmation that `resolveSession`'s server-side path does fail open as documented,
for the no-cookie/no-env case exercised by an anonymous visitor's first load. I have not yet
constructed a request carrying a stale/expired `sb-`-prefixed session cookie against a live (or
briefly-configured) Supabase project to exercise the `getUser()` error branch — that is a real gap,
named here rather than silently skipped, and is folded into part (B)'s audit work in the next rev
(restaufwand item 1).

## 5 — What this rev does NOT close

Per RULING-068's own instruction ("root-cause first... even if parts B/C aren't done yet, file A
first"), this rev is root-cause-only. Not yet done, and explicitly not claimed as done:
- (B) fail-open-and-say-why is not yet implemented anywhere (`browserClient.ts` still throws as of
  this rev; no dev-mode banner or console-warning-by-design exists yet; no production build-time env
  gate exists yet — confirmed by grep, zero hits for a Supabase env check in `astro.config.mjs`,
  `package.json` scripts, or the Makefile).
- (C) no local Supabase dev stack exists yet. The repo's `.gitignore` entries for
  `supabase/.branches/` and `supabase/.temp/` (mentioned in RULING-068, added per this session's own
  git log at commit `715de3c`, "Ignore local Supabase CLI runtime state") are the one lead on prior
  local-Supabase-CLI usage on this repo — not yet traced to who/when/what beyond that commit; that
  trace is next rev's first act.
- Makefile pre-flight checks: not yet added. `make dev` is currently a bare `@$(NPM) run dev`
  (Makefile:216-217) with zero pre-flight of any kind — confirmed by reading the target directly.

## 6 — Carry-forward / resume pointer

Next act: trace `715de3c`'s own diff and any surrounding commits/SOWs for what local-Supabase-CLI
usage already happened on this repo (the `.gitignore` lead), to ground part (C)'s comparison in real
prior art rather than starting from zero. Then audit all `@supabase/*` import sites
(`browserClient.ts`, `ssrServerClient.ts`, `serverClient.ts`, and every caller) for the fail-open
discipline per RULING-068 (B), fix `browserClient.ts` to fail open in dev with a loud named-var
console warning, add an error boundary above `IslandProviders`' children (or above `AuthProvider`
specifically) so one provider's failure can never blank the page again regardless of cause, add a
production build-time env gate, then move to (C)'s stack comparison and Makefile pre-flight checks.

**Channel audit:** all decisions/findings this session are filed in this SOW; no decision lives only
in chat. The one open item (session-cookie-error-branch of `resolveSession` unverified) is named in
part 4 and folded into restaufwand, not left as an unstated gap.

**Reproduction artifacts** (`probe.mjs`, `probe2.mjs`, `homepage-after-hydration.png`, raw server log,
curl headers/body) live in this session's scratchpad
(`/private/tmp/claude-501/.../scratchpad/`) — ephemeral, not committed to either repo; the SOW body
above carries every load-bearing fact from them verbatim so the finding survives without the files.

LOCAL-DEV-RESILIENCE-ROOT-CAUSE-1
