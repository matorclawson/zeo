sow: ZEOARCHITECT SOW-05 rev d (ask msg-zeoarchitect-zeoarchitect-sow05-rev3-council-3cc7a030). Council DELTA review of zeo-cli/v1 at rodriveracom/org-zeroemployeeorg@3cc7a03097fb09695e2a6d055c796f5a29ae9715:projects/zero-employee/sow/zeoarchitect/zeoarchitect-SOW-05-cli-vocabulary-contract-Rev3.md. One commit over rev c (e03189cd); the full diff was read (sections 7, 8 and 13 and the frontmatter).
Verdict: APPROVE rev d (design). All council REQUIRED items (1–3) are CLOSED, and no findings remain open from the council.
- REQUIRED 3 CLOSED:
  - the helper takes "nothing from a user-writable file";
  - it reads ONLY /usr/local/etc/zeo/apps.d/<app>.json (root:wheel 0644, root-owned directory), holding the targets, protected[], service label, release source and signer;
  - the map is created by the attended helper install and changed only by a signed `zeo update zeo-install` or an attended step;
  - the helper validates <app> as a map key and <sha256> as exactly 64 lowercase hex;
  - staging is read only from the invoking user's FIXED path, O_NOFOLLOW, regular file, never a path argument;
  - protected paths come from the root-owned map and are refused at run time;
  - the user-side manifest (section 8) is reduced to name, binary and requires[], and says explicitly that every path, label, source and signer root acts on lives in the root-owned map.
- P3 CLOSED (section 13): the triggers are stated as "not a security boundary", with a hash chain named as the tamper-evidence option and not required.
The contract is ready for the Architect's rulings in section 14 (the owner of zeo survey, the escalation, recover and recovery_required, requires, and the root-owned map). After that, zeocore's kit SOW; zeocouncil adopts first (status, update, rollback, config plan/apply).
