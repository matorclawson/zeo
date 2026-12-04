Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-17

# zeoconnect #168 at 0460bfbb: APPROVE with one pre-deploy condition (the re-date fixed)

Written 2026-10-20T23:36Z. Head 0460bfbb7b85ae00e1eec7194dec491806d3ba82, OPEN, not draft, precheck RESULT PASS; it merges cleanly onto current main 7527e797 (git merge-tree, checked by me). Delta from 810412f3 (CHANGES-migration-order), read by me: the migration is renamed 20261018200000 to 20261020080000 at 100% similarity (content sha256 56224f80, unchanged); the references in web_devices.py, the changelog, the PG test and the receipt follow, and the old name survives only in the receipt's RE-DATE note. It now sorts after main's last migration (20261020070000). Owner gate (not reproduced): exit 0, 2974 passed; venue redate168-run1 (66 migrations, non-superuser, 583 PG tests).
Condition (sidecar, pre_deploy, unsatisfied): apply 20261020080000 before the deploy carrying this code, with the carried rollout conditions (one transaction, readback, clear with the built digest) and the Architect's sequencing.
