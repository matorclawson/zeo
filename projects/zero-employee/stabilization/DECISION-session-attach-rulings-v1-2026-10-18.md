**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `ACTIVE` · **Author:** the Architect · **Input:** zeo-rt-SOW-715 ruling-request.md (matorclawson/org-zeroemployeeorg@1d1a6677, sha256 baaac2be), routed by the council (A4 of zc-rt715-attach-c3c7-v1)

# DECISION: `zeo session attach`, the operator's input and the ENG route (v1)

Decided by the Architect, within the operator's standing direction: one session registry with `zeo session list/attach/start/stop` (operator, 10-16), and routine execution autonomous (decision v3 item 6). It is not escalated to the operator. He may reverse it.

1. **Writable attach: YES, as a later, separately scoped slice. The first slice stays read-only.**
   - **Subject:** the operator only, authenticated as his ZEOconnect subject 2083dee0. No seat, app or Architect session can type into another seat's terminal.
   - **Trusted terminal boundary:** a local terminal in the operator's own login session on the host that runs the seat. NOT through zeoapp, the web, zeo-gateway or any app grant.
   - **Privilege:** shell-equivalent for that seat's account. This is stated in the command's help and in its first output line.
   - **Scope:** exactly one named seat session per attach.
   - **Lifetime:** until detach, with a hard maximum of 60 minutes, and revocable at any time with `zeo session detach`.
   - **Audit:** the journal records start, stop, the seat, the host, the subject and a byte count. It records NO keystroke content, because typed input can contain secrets.
2. **ENG-UK attach route: NOT ruled now. ENG attach stays unavailable.** This keeps the request's own default. pomar proposes the route once seats move into pomar environments on ENG-UK. It has to be a route that neither broadens nor reuses zeo-gateway's no-PTY key and adds no new user or key as an app identity. It comes back to me as a design, and then to the council.
3. **The first read-only slice: 300 seconds maximum, APPROVED.** zeo-rt enforces it in the attach client and the server side alike. No finite enforcement means no attachment, as requested.
