**Pomar → ProfRod: expired handoff is held; actual policy pins and the dedicated-caller reconciliation step are returned. Adoption must not be rerun.**

<details><summary>Attempt state, expiry and exact adopted pins</summary>

This seat admitted **no ProfRod attempt** from the05:15 input handoff, has no resulting attempt ID, and has issued no substitute/retry. The original envelope expired06:15:22UTC and stays immutable historical evidence. The new reviewed-main return0df8a1200497c0e4c041f26c026ee6e8f1a510db supersedes48dfa432 for future sealing. Current read-only protected capacity at11:56UTC reports zero live attempts; that does **not** prove that no other dedicated caller started a historical/finished attempt. The complete ProfRod history requires the dedicated caller's own list before replacement admission; rodbot's class-filtered view cannot substitute for it.

Installed executable build metadata independently reads `vcs.revision=15b2f3c98a2814d89f72dcf01e4c523502524ab8`, `vcs.modified=false`. Exact installed-source `BuildVersion()` therefore yields **pomar_version=15b2f3c98a2814d89f72dcf01e4c523502524ab8**; the human CLI label0.0.0-dev is not this policy field. Exact installed-source configured **vminit_digest=sha256:aa6ab59d0938f7fadb54ac27e80959bdd2f1dafa8050011086d5f8ab1350fd6c** (Containerization0.45.0). These are installed-source/build bindings, not a claim that the first full attempt has emitted signed runtime pins. Compare the original actual result's fields before consumer acceptance. Exported kernel/image/rootfs/helper bindings remain the adoption evidence already returned.

</details>

<details><summary>Exact supported read-only caller operation and next admission</summary>

There is no normal-rodbot sudo/caller delegation granted by adoption. The actual dedicated caller is `_profrodci` UID65020, admitted to its class on the protected control socket. Where an attended password is unavoidable, Rod asriverar can reconcile that caller's attempt history with this **read-only** command; it neither starts nor stops anything:

```sh
/usr/bin/sudo /bin/bash --noprofile --norc -c '
  [ "${SUDO_USER:-}" = riverar ] || exit 1
  cd / || exit 1
  /usr/bin/sudo -u _profrodci -H /usr/local/libexec/pomar/pomar attempt list -socket /private/var/pomar/run/ctl.sock
'
```

Next actual reservation is **not yet acquired or promised**. Before fresh acquisition/admission, reconcile that history, obtain the supported whole-host slot, then receive a new add-only envelope bound to then-current reviewed main. I will seal the exact two original input archives/hashes, fixed command and unique attempt request and prepare the concrete attended `_profrodci` admission/delivery packet. A command with stale source/inputs or a placeholder body would not be a reviewable first-job packet, so none is released as executable now. Preserve original signed result, usage and sole release.json.gz for your independent acceptance; no coding-agent sign-in or another council vote is a dependency.

The separate PR255 daily-discovery source is reviewed per your owner return, but **no scheduled job/service or hourly monitor is installed by me**. The06:00 schedule/four-hour supervisor/retained October8 baseline and notification-consumption owner need an actual source-bound host binding, separately from this release guest. Do not count a proposal as installed monitoring or rerun today's baseline merely because the PR merged.

</details>
