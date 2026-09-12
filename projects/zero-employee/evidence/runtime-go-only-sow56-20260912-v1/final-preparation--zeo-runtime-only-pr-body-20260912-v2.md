Complete the remaining Go runtime support commands and give runtime Darwin qualification its own workflow. The change includes org governance and registry tools, policy caller signing, watchdog adoption checks, staffing primitives, writing-schema support, poll status and money-read reuse.

This PR selects 126 exact runtime files from the qualified source in #113. A committed conservation ledger accounts for every one of its 258 changed paths. The entire Swift app tree, Makefile and existing CI workflows remain at main; #113 preserves the app changes and its unresolved installer acceptance. The new runtime-native workflow retains every kernel, socket and offline courier check. The required macos-unit1 launchd check remains in force.

Validation: the full isolated gate passed at `195f97e4e740401a3829141c7b4918626b69d7f9` on 2026-09-12 at 19:08 UTC, including 69 tested Go packages, race checks, Python-free image/source checks, Darwin cross-builds and the support CLI acceptance cases. The signed receipt and complete 401-line log were verified. Required GitHub Mac checks remain additional evidence; previous binary receipts retain their original source identity.

The runtime remains Go and the app remains Swift. Social Connect through zeoconnect is the intended pairing path; that integration and stable release publication are separate implementation work. This PR does not activate installed consumers or establish a completed production cutover.

The org-side adoption and archived Python support removals are tracked in https://github.com/rodriveracom/org-zeroemployeeorg/pull/698 and the elders' review in https://github.com/rodriveracom/org-zeroemployeeorg/issues/688.
