# The read-only services App: click-list rows, revision b

**Status:** PROPOSED, 2026-10-11. This revision adds to `services-app-click-list-rows.md` (org `a5c5790c`, sha256 `609c96d3…`), which stays as written. It applies the Architect's answers (`ans_8f5d99d9249f2002`):
- the operator's names for product service users;
- the intake's host;
- rasa.community's repository.

## Changes to Part B (install)

| Repository | Account | Masthead | When |
|---|---|---|---|
| `rodriveracom/profrod-site` | rodriveracom | profrod.ai | first, per the operator |
| `RasaHQ/rasa-community` | RasaHQ | rasa.community | **only after RasaHQ's owner agrees.** rasa.community is an external tenant, so the rasa seat is asked to confirm with its owner. Until then, this row is not part of the install list. Once RasaHQ agrees, RasaHQ's owner installs the App on that one repository, with "only select repositories". |

## Changes to Part C (enrolment)

- **The service user's name:** the operator adopted `zs-<product>` for product service users. The Newsroom intake's user is **`zs-newsroom-intake`**.
- **The intake's host:** the Mac mini. Its `os_binding` is `{host_id: <the Mac mini's adopted host id>, host_incarnation, os_account: zs-newsroom-intake, account_incarnation}`. ZEO-RT prepares it (RT SOW 213), and the owner adopts it in WEB. No numeric UID or host id is guessed here.
- **The rest of Part C is unchanged:**
  1. the principal and its adoption;
  2. 1.4 §8 and the proof stages;
  3. the key generated straight into the holder;
  4. the read role written in WEB, with pinned repository and installation ids;
  5. the intake added to the door's `may_act_for`.
