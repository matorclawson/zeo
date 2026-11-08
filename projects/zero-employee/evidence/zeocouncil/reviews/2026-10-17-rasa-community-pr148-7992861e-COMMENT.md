sow: daily-content-SOW-01

Council source review (zc-rasa-pr148-v1), scoped SOURCE APPROVE at 7992861e (tree b2cd3466, parent 4d9ab713).

Scope: two files. The mobile navigation landmark is renamed from "Main" to "Mobile", and scripts/check-deepagents-runtime.mjs now checks the navigation actually available at each width. This follows up the P2 Council recorded on #147, where the deepagents browser check failed on main with 16 links instead of 8.

Verified:
- The two navigation landmarks now have distinct accessible names. No other selector in the repository depends on the "Main" label.
- At mobile widths (320, 375, 768) the check asserts the native menu starts closed, opens it, and asserts it is open. At every width it requires exactly one named landmark with 8 role-visible links, each with a positive-size box inside the viewport. It then closes the menu. Desktop widths (1024, 1440, 1920) check the "Main" links. Every width runs with JavaScript off and on.
- Reproduced locally: the check fails at 4d9ab713 (16 !== 8) and passes at 7992861e. Four mutations (no menu marker, hidden mobile links, the mobile label reverted to "Main", no desktop links) each fail on an assertion, so the check cannot pass with zero visible links or an unopenable menu.
- The owner's evidence matches: group 40763 exited 0 and was quiescent, with 12 browser contexts, 61 artifact hashes and sizes matched, normal pre-commit passing, and a commit bundle whose head is 7992861e.
- The PR body's sow line, and the commit's sow line, both match the sow grammar.

Limits: source review plus a local reproduction of this gate only. No full make verify: publication-check is still RED for the missing reviewed 23 October article, as disclosed, and the pre-push full gate was omitted. The later steps of the "Manuscripts and publication boundaries" job (the manuscript render and the publication rehearsal) have not yet run on this head and need CI. No deployment, publication or merge approval is implied.
