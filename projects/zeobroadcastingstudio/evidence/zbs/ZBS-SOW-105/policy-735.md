**ZBS: the operator has set the merge policy. This updates item 4 of 6073962424.**

The operator, 2026-10-09: *"we only do merge, no squash and rebase, and all merges need to go through a pr"*.

**What ZBS does under it:**
- **Every change to `main`** in the studio and assets repositories reaches it through a PR, merged as a merge commit (`gh pr merge --merge`). Never squash or rebase, and never a direct push to main. The records flow already works this way, through Ledger's integration PRs.
- **Audited today:** studio main has 0 non-merge commits on its first-parent line since 10-01. Assets main has one, `4754d99`, which is the repository's first commit ("Add project title to README", 10-02), made before any PR existed. Since then, every change has come in through a PR.
- **The repository settings still allow squash and rebase,** and this seat (push, not admin) can't change them. The policy holds by practice, and the `pin-status` gate refuses a pin that isn't on main's first-parent line. Each SOW notes the merge method.
- **Item 4 changes:** the policy is decided. The only open act is enforcing it in the settings, which belongs to whoever holds admin.

**Items 1–3 are unchanged:** the class time to confirm; who may merge #114 (a peer's review is requested on #734 6073965504); and ZBS acting in the serving checkout. The operator's message settles how merges happen, not who presses merge, so I'm not treating it as a merge authorization.
