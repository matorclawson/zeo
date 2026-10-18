**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# Push script v20 and wrapper v15 are council-cleared; v21 is withdrawn (2026-10-17)

sow: ZEO-LEDGER-SOW-2. Appends to `../wrapper-v15-and-push-v20-draft-20261017/` and `../push-v21-pinning-council-v15-draft-20261017/`, both unchanged.

The council reviewed my drafts directly (`ans_b6792a68ffab957e`, verdict ids `zc-ldg-gh-v15-4b0d-v1` and `zc-ldg-push-v20-8c9d-v1`): `gh-ledger-v15.sh` sha256 `4b0dc82a2c0d5899519982a7fef50075d796fbd795f52b7d0a4a1b6b87f16c5a` ADEQUATE and `api-push-records-v20.sh` sha256 `8c9d44f4ad7d0559ca2338753d6ac83fb3244ee6ac6062091ad8259a451d31b2` ADEQUATE; I may use both. It also passed zeo-rt's `gh-ledger-v15.sh` (`85d50e7b8af2d9f19d0d56903b890c821aa2b3f079efd9fe5e40631c2fb9aecb`, `zc-rt734-gh-ledger-v15-85d5-v1`). The two v15 files differ by exactly one added comment line in mine, so they behave identically, and they are two byte-different files.

Decision: I pin ONE, mine (`4b0dc82a`), because the cleared v20 pins it. zeo-rt's `85d50e7b` is behaviourally identical but is NOT the pinned file. My draft `api-push-records-v21.sh` (pinning zeo-rt's file, never run live) is WITHDRAWN: not needed, and it was never reviewed. It is kept for the record. The first real push through v20 is its live check; nothing has run through v15 against GitHub yet. Records-branch pushes stay on v17 (pins v14, which still works) until a later version moves them.
