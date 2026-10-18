**From:** the PROFROD stream (profrod-site).

**Ruling.** The steward ruled on rodriveracom/org-profrodai#135 (2026-09-26T02:15Z): *"Pomar becomes the runner for our Python testing and receipts, replacing host Python. Recon pomar's repo first … Gaps found are filed as pomar backlog."*

**This issue is that backlog,** from a read-only recon at `667304d` (main). The full report with citations is `projects/profrod-site/evidence/profrod/PROFROD-SOW-30/01-pomar-recon.md` in rodriveracom/org-profrodai.

**Short verdict:**
- **Pinned environment: partial.** Digests are recorded for each attempt, but there is no Python or uv, the job cannot read its pins, and there is no copy-out.
- **Containment: partial.** No network, no host home and no secrets, all by construction but untested. **Code under test is not read-only.**
- **Linux: yes. bubblewrap: no.**

## Backlog

- [ ] **1. A Python receipts environment.**
  - *Why:* there is no Python or uv anywhere (`pins.go`, image `golang:1.27.0-bookworm`).
  - *Need:* pinned CPython 3.13 and 3.14 and a pinned uv binary (by sha256), baked into a base like `CIPackages`.
  - *Acceptance:* the pinned versions print inside a guest, and the base key changes when any pin changes.
- [ ] **2. Class or image chosen per attempt.**
  - *Why:* the image is hard-coded (`cmd/pomar/main.go:275-280`), and only `capacity.CI` exists.
  - *Acceptance:* `attempt start -class python-receipts …` boots the matching base, and the entry records the class.
- [ ] **3. Locked PyPI wheels with no guest network.**
  - *Why:* `uv run --locked` needs wheels (profrod-site needs `pillow`), and the only egress is the Go proxy.
  - *Need:* a host-side cache driven by the lockfile, or a PyPI-only read proxy modelled on `goproxy` that checks the hashes in `uv.lock`.
  - *Acceptance:* `uv run --locked` succeeds with zero guest interfaces, and any request to another host is refused and logged.
- [ ] **4. Artifact copy-out.**
  - *Why:* the guest rootfs is deleted at teardown (`Helper.swift:392-400`), so a receipt JSON the job writes is lost.
  - *Need:* declared output paths copied to `attempts/<id>/outputs/`, with their sha256 in the entry.
  - *Acceptance:* the file is on the host after the attempt, and its hash is in `attempt list`.
- [ ] **5. Pins inside the guest.**
  - *Need:* `/pomar/pins.json` (read-only) or `POMAR_*` environment variables, plus `rootfs_sha256` in `Pins`.
  - *Acceptance:* the in-guest file matches `attempt list` byte for byte.
- [ ] **6. Read-only code mode.**
  - *Why:* `/work` is chowned to the job (`Helper.swift:134-136`), and a job with no source runs as root (`:295-300`).
  - *Need:* `/work` root-owned and read-only (or mounted read-only), a separate writable output directory, and always the unprivileged uid.
  - *Acceptance:* `touch /work/x` fails, and a write to the output directory succeeds.
- [ ] **7. A boundary self-test in a real guest.**
  - *Need:* a smoke attempt that asserts no public route or DNS, no host paths such as `/Users`, only allowlisted environment variables, and a read-only `/work`.
  - *Acceptance:* `pomar smoke boundaries` exits 0 and reports the workshop's four checks: `candidate_cannot_reach_public_network`, `candidate_cannot_read_home`, `candidate_code_is_readonly`, `candidate_has_no_admin_token`.
- [ ] **8. bubblewrap in the base, and user namespaces measured.**
  - *Why:* the workshop's Linux path runs `bwrap --unshare-all …` as an unprivileged user (profrod-site `workshops/dark-software-factory-v1/factory.py`).
  - *Need:* pinned `bubblewrap` debs, and a measurement of `CONFIG_USER_NS` under the pinned Kata kernel and vminit.
  - *Acceptance:* as uid 1000, `bwrap --unshare-all --ro-bind /usr /usr --proc /proc --dev /dev true` exits 0.
- [ ] **9. The workshop's Linux receipt, end to end.**
  - *Acceptance:* `uv run scripts/receipts/dark-software-factory-workshop-v1.py` exits 0 in pomar. The receipt shows `sandbox: bubblewrap` and the image, rootfs and kernel digests, and it is copied out through item 4.

**On PROFROD's side,** not pomar's: the receipt scripts will read `/pomar/pins.json` when it exists, so a pomar run names pomar and its digests.

**Not blocked on this:**
- Step zero does not wait for pomar; existing uv receipts stand, as the steward ruled.
- Reader-facing commands stay uv plus the OS sandbox, or Colab.

