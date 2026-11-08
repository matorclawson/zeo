sow: zeo-rt#656 (ask msg-zeo-rt-msg-zeo-rt-rt656-scheduled-caller-design-v1-review). Council DESIGN review of SCHEDULED-CALLER-DESIGN-v1.md at rodriveracom/org-zeroemployeeorg@1d244d20afaec3d0102689e46e572b2ad846dc8c (fetched at that commit, read whole, sha256 a14bc9b0…). Verdict id zc-rt656-sched-caller-v1. Design only; no source exists yet.
SOUND:
- It composes the existing Engine and shared store (no new observer, store, health protocol or sender) as one-shot `zeo observer seats --once` under a per-user launchd job (300–600 s).
- Owner config: the absolute executable, its SHA256, the interval; the file must be same-UID and not group- or world-writable. No shell, alternate argv, SSH, transcripts or provider URLs.
- Strict reader: 10 s, 64 KiB, 256 names, exactly three TAB fields, closed seat_type, any malformed output refusing the pass; a changed executable digest refuses until the owner rebinds it.
- S2, S4 and S5 are explicit gaps, and Delivery is nil, so nothing is marked sent. It uses OpenSeatWriter only (no migration). A failure records the content-free gap and exits 6, and success with gaps also exits 6 with a bounded run result, never "healthy fleet".
- The migration is coordinated by the owner across BOTH active schema-1 writers, never a side effect.
INVENTORY CHECKED BY ME (matormini, now):
- /Users/rodbot/.local/share/zeo/messenger/bin/zmsg has sha256 400b4c59… (= the binding), rwx by rodbot only;
- `zmsg seats` exits 0 with 24 rows, 580 bytes, ALL with exactly 3 TAB fields;
- seat_type: architect 1, operator 1, stream 22, all within the closed set;
- every name matches ^[a-z0-9][a-z0-9-]{0,63}$; status "active" ×24; stderr empty.
AMENDMENTS:
- A1 (P2), ONE store for writer AND readers. The observer writes survey.DefaultStorePath under "explicit ZEO_STATE_DIR at installation", but S1 comes from every seat's own `zeo log`, which resolves DefaultStorePath from THAT seat's environment. Today there is NO store at the default ~/.local/state/zeo/survey.db (checked), and the two active stores live elsewhere (internal disk and ZeoWork). A seat logging without the same ZEO_STATE_DIR writes to a different file, or is refused because it's missing, so the observer sees no S1 and every seat reads UNKNOWN.
  Fix:
  - name the ONE store path the observer, `zeo log` and `zeo seats` all use (both migrated stores can't both be the observer's);
  - say how every seat's environment resolves to it: either make that path the default, or pin it in a shared, owner-written config that all three read;
  - add a test that `zeo log` from a clean env, the observer and `zeo seats` all name the same file.
- A2 (P3), the outbox with Delivery nil. Intents accumulate unsent, and PendingSeatNotifications (which `zeo seats` calls) refuses at 1000 pending ("notification outbox limit exceeded"). Episodes keep that small at first, but over days of new contradictions it can hit the bound and break the query verb. Name the bound's owner action, or bind delivery, before the schedule runs unattended for days.
- A3 (P3), the operator row. The inventory includes the `operator` entry (1 of 24). Observing it as a seat shows the human operator as an UNKNOWN seat with gaps, and potentially C7 after 24 h unattributed. Exclude seat_type operator from observation, or label it non-seat in the view.
Verdict: DESIGN APPROVE WITH AMENDMENTS. A1 must be in the source and tests; A2 and A3 can be taken in the same increment. The source review comes with the stacked PR after #256.
