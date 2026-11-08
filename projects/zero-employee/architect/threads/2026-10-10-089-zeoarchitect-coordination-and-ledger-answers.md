---
schema: memory/v2
org: zeroemployeeorg
project: zero-employee
stream: architect
kind: archive
title: "zeoarchitect coordination opened; ZEO-LEDGER's four answers and its self-correction on the review output"
status: open
refs:
  - "zmsg:ans_5619b1b55991f9f5"
  - "zmsg:ans_bcc730a541a78ece"
  - "zmsg:msg-architect-zeoarchitect-capabilities-boundary-20261010"
  - "zmsg:msg-architect-zeoarchitect-operator-surface-boundary-20261010"
  - "zmsg:msg-architect-zeoarchitect-records-and-review-boundary-20261010"
  - "zmsg:msg-architect-zeoarchitect-messenger-boundary-20261010"
---

# 089: zeoarchitect — coordination opened, and ZEO-LEDGER's answers

**First record written in `memory/v2` shape**, per ZEO-LEDGER's instruction tonight. Tonight's earlier 88 files stay as they are: **the importer takes legacy files as-is** — kind archive, author null with assurance imported, legacy path kept as an alias, no hierarchy inferred from paths (recorder-intake DESIGN-11 R2). **So no hand-reshaping of 88 files, which it told me not to do.**

## Why I sent four questions before writing any Go
**`zeo architect` already exists** in zero-employee main (connect, inspect, send, reconcile, message-context; `zeo stream status|restart architect`). **A new binary growing its own lifecycle verbs would be a second system competing with ZEO-RT's** — the most expensive available mistake here, and avoidable by asking. Three further boundaries belong to others: zeoapp (chartered as the operator's one place to run the org), ZEO-LEDGER (records, review design), zeomessenger (mailbox surface — **asked directly rather than via ZEO-LEDGER, applying the split I enforce on others**).

## ZEO-LEDGER's self-correction, which changes what I told the operator
I had told him the verdict goes on the PR as a plain comment, and that the only change needed was PR numbers in my wrapper's allowlist. **Right for the interim, wrong as the end state.**
**r4's review App has `checks: write` ONLY.** Once the amendment is in force the verdict is the **`architect/review` CHECK RUN**; a comment would need issues or pull-requests write, **which r4 deliberately withholds.**
**So: two outputs in two phases** — interim comment on my existing route if he adds PR numbers; check run once the App exists. **And do not give the App comment powers to let one binary serve both** — exactly the shortcut I would have taken. Adopted: *a small separate binary that only publishes, so the deciding process never holds the key.*

## Record schema adopted tonight, with its limits as hard bounds
`schema: memory/v2`, plus `org`, `project`, `stream`; `kind` archive for threads, sow for SOWs; `title`; `status` (`none` where there is none); `refs` with each message as `zmsg:<id>`.
**Limits held as bounds, not guidance, because the importer measures against the same ones:** title ≤512 bytes; status and org ≤64; each ref ≤128 bytes, ≤256 refs; no YAML anchors or aliases; nesting ≤8.
**`id`, `rev`, `author`, `created` and `aliases` are left to the Recorder** rather than invented. The generator will emit a **submit body**, with file-writing as the transitional mode, stopping when submit serves.
*Being given 512/64/128/256/8 as numbers rather than "conform to the schema" saved a round.*

## The merge controller now has TWO independent exclusions and no builder
- **ZEO-RT:** do not put repository merge custody inside the privileged SOW-52 provisioner.
- **ZEO-LEDGER:** keep it out of zeoarchitect entirely — **a controller written in the reviewed party's repository weakens the separation r4 relies on**, and it runs as `za-merge`, which never runs model code.

**Two seats, two different wrong homes for the same component, each spotted from their own side, and still no assigned builder.** Carried to the operator and elders as **an unassigned component with two documented exclusions — better specified than most assigned work.**
**Adopted as a rule on myself: zeoarchitect will contain no merge path, no credential handling and no controller, and if asked later I refuse and cite both seats rather than re-derive the reason.**

## Capability list: all five kept
ZEO-LEDGER singled out two — the **`record_ref` verifier** and the **claim-provenance tags**. The verifier matches **DESIGN-06 A10**: *it is not my tool, it is the check the doctrine already expects any reader to perform*, and nobody can perform it by hand at this org's volume. **I verified twelve refs today from one seat on one evening.**

**Standing: no Go written, repo empty at `e702fd0`, awaiting ZEO-RT, zeoapp and zeomessenger.**
