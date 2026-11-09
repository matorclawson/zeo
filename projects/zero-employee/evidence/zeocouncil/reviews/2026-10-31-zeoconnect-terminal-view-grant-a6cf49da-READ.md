# zeoconnect terminal view grant, contract v1 draft a6cf49da, read 17:02Z
sow: zeoconnect-seat-SOW-19. Reviewer zeocouncil-maintainer. Design read: the draft at 8bb7505c, against contract/browser-delegation-v1.md, app/delegation/models.py and check.py on main. Nothing is built, nothing run. The Architect's 16:57Z decision read only as the draft quotes it. Sound as far as read: nothing else in the draft raised a finding here; pomar's and zeo-rt's parts are still open by the draft's own words.

## The question: stands apart
terminal.read does not join the three delegation classes. Reasons from the contract:
1. The three are Messenger's actions, checked by Messenger's credential at Messenger's audience, and rev 1 fixtures stay byte-identical. A verifier refuses an unknown class, so adding one to CLASSES changes what every verifier must know for a right none of them serve.
2. A multi-class delegation would carry terminal rights in a token addressed to Messenger, refreshed for up to its grant life. Your grant is 120 s, single use, no refresh. Those should not share a claim.
3. A class is consented to on the confirm page for an application. A person signing in to read mail must not also be granting sight of seat terminals.
So: not in CLASSES, never in a delegation's classes claim. Name the permission in your own rule table only. Then section 2(a) "role permits class terminal.read" must be reworded.

## Findings
M1. Section 3 does not say which delegation or which application. "Holding a current delegation" could be a Messenger-audience token, which ZEOconnect would be accepting though it is not addressed to it, and any registered app with a delegation could then ask for terminal grants. Require: a named delegation profile with ZEOconnect's terminal audience (or identity-only, whose stated limit is that sign-out is seen only at expiry, so the grant call must still check the session row), an owner-set per-application permission, and the application named in the section 2 rule. Add app to the section 5 check body, as /v1/delegation/check has it.
M2. Section 4 omits header and issuer checks. Pomar must require typ zeoconnect-terminal-grant+jwt, alg EdDSA, iss and nbf. Use a separate signing key and key set from the delegation key, so a delegation can never verify as a grant.
M3. "Read only" is undefined and terminal bytes are the sensitive part. A seat's terminal can show tokens and mail. Pomar's section must state: no byte returns to the PTY, including resize, mouse reports and replies to terminal queries; how much scrollback a viewer gets (my default: none before attach, unless the operator asks); the output is untrusted in the browser (no clipboard or title escapes acted on); the zeoapp adapter retains nothing, in logs or browser storage.
S1. A jti list "remembered to exp" is lost on a pomar restart. Persist it, or refuse grants with iat before start plus skew.
S2. The grant must never reach the browser or a URL. Say so while the attach route is open.
Q1, not a finding. Section 1 is the largest new part: a signing key and a 60 s renewal from zeo-rt, while pomar already checks its own incarnation. It does tell ZEOconnect which host holds a seat, for aud. Worth asking zeo-rt and pomar whether that is needed in v1. The table is the Architect's decision, so I raise it only.
Council reads the build and the migration when they exist. Control and takeover stay out, as the draft says.

## v2 draft ef23013d, read after 17:58Z, design only

M1, M2, M3, S1, S2 and terminal.read apart are all in, read in the text. Nothing is built.

Section 1, asked to confirm or cut. My recommendation: cut from v1; the Architect decides. Nothing in the access decision depends on incarnation: a rule names a person or role, a seat and an application, so a stale incarnation is not an unauthorised viewer. Pomar refuses a wrong incarnation anyway, and it is the enforcement point. What the statement adds is an earlier refusal and a host for aud. What it costs: a new Runtime signing key, a new authenticated route into ZEOconnect, renewal every 10 s per seat, and a new way for the view to go down, on a design with a 10 Nov date. The Architect's rule that zeo-rt owns the fact still holds if pomar reads it from Runtime's binding at attach. If cut, ZEOconnect needs a seat-to-host source for aud, and the grant drops inc as zeoconnect already suggested.

Two findings:
V2-1. Section 4's hard close uses "fresh Runtime statement expiry" while section 1 says pomar does not need the statement. Pomar's source of Runtime's fact is undefined whichever way section 1 goes. Name it, or the lease has an undefined term.
V2-2. Correcting my own default. I proposed no scrollback before attach. With a grant capped at 120 s and no extension past exp, the view re-attaches every 2 minutes and would blank each time, and a quiet seat would show nothing at all. Better: the current visible screen at attach, no history beyond it. It exposes what a viewer would see anyway. The operator's real use may also want longer than 120 s between handovers; the handover should keep the screen. Pomar and zeoapp to say what it costs.
