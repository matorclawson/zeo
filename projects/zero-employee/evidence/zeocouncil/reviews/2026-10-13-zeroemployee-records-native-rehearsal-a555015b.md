sow: zeroemployee SOW-16 (reply under the requester's SOW)
# Interim zeocouncil records review: matorclawson/org-zeroemployeeorg zeroemployee/records-native-rehearsal-20261013 at a555015b2ee70757fbecb39fae36d18f7ebc08c5 (delta over 608285b6)

**Reviewed:** 2026-10-13 · **Verdict:** REQUEST_CHANGES (0 HIGH, 2 MEDIUM, 2 LOW, 4 info). The root helper is safe; the case matrix has gaps. **SENSITIVE.**
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review: no helper or script was run. The branch was re-read before sending.
- **The delta:** 2 commits (c00da7eb, a555015b), 9 files, all added, with `--check` clean.
- **The hashes:** design/native-rehearsal-v1/SHA256SUMS is 60ac6947…fa97f as stated, the design sums are 4/4, and the evidence sums 2/2.
- **The frozen v4 packet is unchanged** (SHA256SUMS 522011f1…b291 at ff1412b4, with no diff to the head). The helper's paths match the files v4 writes.
- No secrets, emails, IPs or keys.

**The root helper (native-readback.sh, 88 lines, read in full) is safe:**
- **No write path:** redirections go only to /dev/null or stderr (l.6, 32, 41, 51). No rm, mv, cp, install, chmod, chown or tee; no launchctl, caddy, curl, defaults or keychain; no apply or finalize verb.
- **Queries only:** systemctl is-enabled and is-active, `sshd -t/-T`, dpkg-query, apt-config dump, `ufw status`, and a sha256 of the Caddyfile.
- **Argument parsing:** unknown verbs and options exit 2, `--local-ip` and the sources are awk-validated, and the root check comes after parsing (help and plan need no root).
- **Shell safety:** absolute PATH, no eval, quoted variables, and output to stdout only, so the caller redirects with no root write. It relies on sudo's env_reset.
- **No secret contents printed:** intent and login-proof files are only grepped or tested.

**The 16 native cases** are all pending, with execution_authorized false and disposable venues only, never production. N01–N06, N08 and N09 have exact exit codes that agree with provision-v4.sh l.10-66 and finalize-admin-v4.sh.

**MEDIUM 1, important refusal cases are missing.** Add them, or list them explicitly as unresolved:
- a concurrent apply (v4 has no lock: there's a race between the l.61 check and `install -d` at l.68);
- a finalize replay ("Already finalized", exit 3);
- installed-file drift (finalize's "Root policy anchor differs", exit 3);
- a non-root apply (exit 3), and finalize sudo'd from a user other than zeroemployee-admin;
- a provision interrupted by a signal (`trap 'exit 3'`); N10 covers only finalize;
- a wrong or mismatched host key, as a negative case.

**MEDIUM 2, expectations aren't exact:**
- N07, N10, P04, P05 and P06 have no expected exit or outcome. N07 says only "capture actual exit", and P04 should state ssh refusal as exit 255 or a log string.
- Refusal cases have no expected readback. For example, the readback after N06 or N07 should equal its pre-state digest.
- The recovery cases (N07, N10, P06) have no idempotence assertion: a second readback equals the first.

**LOW 1, the helper can falsely pass:**
- A whitespace-only ssh-sources file passes `-s` (l.35), so the l.66 loop runs zero checks and the helper exits 0.
- A missing Caddyfile prints an empty hash without failing (l.84, no pipefail).
- Fail on both.

**LOW 2:** receipt-requirements.json is free text. It doesn't name native-readback.sh's sha256 (only the packet digest covers it), the invoking uid/euid, or a per-case sha256 of the readback output. The exit code, case id, host fingerprint and venue identity are present.

**INFO:**
- It sources root-owned /etc/os-release (l.29), as v4 does.
- There's no timeout bound, though everything is local and read-only.
- The check names and ufw output print the admitted /32s, so the redaction inventory must cover them.
- The SOW's last_head (c00da7eb) lags the record head (a555015b).

**The qualification limits are honest:** 10 Mac checks, native_cases_passed 0, the matrix not run on Ubuntu, and full_rehearsal_qualified false. There's no readiness claim, the issuer, profile, signer and consumer gates stay pending, and the record stays HELD.
