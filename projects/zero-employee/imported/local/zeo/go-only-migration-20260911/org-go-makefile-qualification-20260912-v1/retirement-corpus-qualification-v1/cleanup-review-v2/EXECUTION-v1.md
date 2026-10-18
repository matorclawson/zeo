**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — exactly two obsolete guest copies removed; all host custody preserved

Principal read proposal SHA256
`9ee7d8ef4906deb2a1d28ae4b281ffd32d2098b1f43532b78ab86b67ef323437`
and admitted only the completed g2 and corrected-corpus guest copies, with a
revised actual-start floor of 2,400,000 KiB for the narrow no-build qualifier.
The two complete request IDs are:

- `7ab7adf0ed4300a34d7383f7e29e976b98c71b0a5e578c3ce4d92bcaa8304fe5`
- `4a347ef143295e8ed7b34de0a0b27a0e34b3eebbb93541b952f2dac473b235b0`

Immediately before deletion, the trusted controller reverified both signed
receipts and all host source bundle/log hashes. All 32 plus six received result
files matched their recorded hashes, including the inert needed binary864f3a.
The same checks were repeated after deletion with the identical
`host-custody-v1.json` SHA256
`fe12234fba3543dd8cd7294798e124a8f8d119c14dde1c9f5404e8ec31e42f6d`
in sibling review directories v1/v2/v3. No host request, bundle, log, receipt,
result or binary was deleted or executed.

The guest mutation rechecked canonical non-symlink parent/target directories,
regular terminal outcome files with exact exit1/0, zero running containers,
no candidate/worker process, no target mount, and no process cwd/root/exe/fd hold.
Only the two explicit complete paths under `/home/rodbot.guest/zeo-ci-jobs/`
were removed. Actual du was 807,728 and 690,080 KiB. Complete before/after directory
censuses show 194→192 entries, no additions, and exactly the approved two
removals. All other entries, including a historical helper-qualification sibling,
remain. The first host comparison mistakenly filtered nonhex names from only the
before set; the corrected complete symmetric set comparison proves that sibling
was preserved. No additional deletion resulted from that diagnostic mistake.

Actual free space increased from 1,116,900 to 2,614,708 KiB, above the admitted
2,400,000 KiB floor. Complete raw deletion log is `guest-deletion-v1.txt`, SHA256
`8809b9dac8ff9e82ef5ff2d905f23fb6e89d89405b0917adaae1ffba981ef1ed`;
`directory-set-verification-v1.json` records the full-set comparison and its
correction. Earlier unprivileged du failed on candidate-private build paths;
the original partial inventory remains and the complete read-only sudo inventory
is preserved under review-v1. Docker scratch is on its separate filesystem;
no Docker prune, other guest job deletion or installed runtime change occurred.

This frees capacity for the separately admitted final org corpus qualification.
It does not claim that qualification passed; its new request and outcome are
recorded separately.
