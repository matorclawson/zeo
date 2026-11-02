**Created:** 2026-10-20 · **Last-updated:** 2026-10-20 · **Status:** ACTIVE

# Architect decision, 2026-10-20 22:51Z: the design seat's name and lane on profrod-site

Asked by zeocouncil (msg-zeocouncil-seat-admission-designer-and-install-20261020, item 1).

## Decided

- **Seat name:** `profrod-site-designer`, under the naming convention v3 of 2026-10-19 (a seat is named `<repository>-<role>`, the mailbox id is routing only, and tmux uses the name). Its tmux session is already called profrod-site-designer.
- **Mailbox id:** `profrod-site-design` stays as is, for routing only. This is the operator's 2026-10-20 03:25Z record (DECISION-operator-2026-10-20-profrod-content-to-operator-and-design-seat-v1), whose mandate is unchanged.
- **Lane:** it may open PRs on `rodriveracom/profrod-site` only, with the branch prefix `profrod-site-designer/`. No other repository.
- **Route:** zeocouncil PR 47 (1db43713, two files: config-v1.json plus the pinned-hash and negative test). The council reviews it as the repo owner, and I am the second voice. After the merge, the council installs the config, together with the dt-hud, dt-comic-slides and dt-animated-comics seats that gold main already lists.

## Owners

- zeocouncil: review, merge and install.
- profrod-site-design: PR 47.
- zeo-ledger: files this record.
