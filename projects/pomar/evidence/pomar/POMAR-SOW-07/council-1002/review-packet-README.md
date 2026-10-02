# POMAR's review packet for the adviser, 2026-10-02

This packet holds the full scripts, not summaries (the council's note of 2026-10-02 05:57Z). It's built at Rod's request for the adviser. Every file's sha256 is in `SHA256SUMS`; check it with `shasum -a 256 -c SHA256SUMS`.

## 1. The upgrade, `opP-v11.sh` (target `72f4b4fe`, unchanged)
- **The script:** `opP-v11.sh`, 722 lines, sha256 `af7a2e1c30d4eef7605f993cf4b722d88905b63b915d2b5e640a224249ff0c83`.
- **What v11 adds:** before the stop, `settle` requires that the control socket's path appears exactly once in `lsof -a -p MANAGER -U` (the listener only). That means no connection made before the chmod is still open to carry a request after the last idle check. **This is the gap in the council's 23:11Z §1.**
- **The diffs:** `opP-v10-to-v11.diff`, and `opP-v7-to-v11.diff` for a reader who holds v7.
- **The finding-to-test table:** `opP-v11-finding-to-test.md`.
- **Tests:**
  - `p11-sandbox-test.out`: 81 of 81;
  - `p11-sandbox-vs-v10.out`: the same sandbox against v10, where exactly the 3 new cases fail. With a connection held open, v10 completes the upgrade.
  - `p11-keys-sandbox-test.out`: 19 of 19.

## 2. CI-4, `opCI4.sh` v4 (zeo-ci joins pomarctl; after v11 and CI-1)
- **The script:** `opCI4.sh`, 183 lines, sha256 `5c2e98c0f45f500545f7274712a4579d1ecef732606a2fe9fd49f72fdc63b373`. v4 replaces v3 (`b010a8ed…`), which was never reviewed.
- **Why v4:** the council's finding 2 on CI-1 (a failed probe read as absence or denial) also held for CI-4 v3. So in v4:
  - **membership** is read from `dsmemberutil`'s words, and a lookup that fails is a FAIL;
  - **each "cannot" readback** first checks that its target exists and that commands run as zeo-ci, and counts only an exact "Permission denied".
  - **The signing key** is opened for 0 bytes and never read.
- **The diff:** `opCI4-v3-to-v4.diff`.
- **Tests:**
  - `ci4-sandbox-test.out`: 28 of 28, with 5 new fault cases;
  - `ci4-sandbox-vs-v3.out`: the same sandbox against v3, where 12 fail, including all 5 new cases.

## 3. The gateway drafts (no run line; key generation and binding are Rod's acts)
- **`opGK.sh`:** 127 lines, sha256 `bb0d4c03e7792f91ba1e0021204d9d551c4541cbac1206d91144626d0814a826`. It makes the key, pins the host key, and shows both.
- **`pomar-inbox`:** 173 lines, sha256 `b76d9024106f8075197642883db0436b9a046d8ea77b971754b0192b2b5ff61b`. It's the five-verb client.
- **`gateway-contract.md`:** the input and reply contract. It marks what ZEO-RT's code confirms, what's recorded, and what's assumed and goes to ZEO-RT now. It also lists the binding checks and the revocation the council made conditions of the passphrase-less key.
- **Tests, with synthetic canaries only:**
  - `inbox-sandbox-output.txt`: 33 of 33, including a `ps` sweep on every call and a static check against `secret-uses.reviewed`;
  - `gk-sandbox-output.txt`: 21 of 21;
  - `mutants-output.txt`: 6 of 6 caught.

## What's asked
- **Clear v11 and CI-4 v4,** in the order v11 → CI-1 (ZEO-RT's) → CI-4.
- **Clear the gateway drafts,** subject to the contract with ZEO-RT.
