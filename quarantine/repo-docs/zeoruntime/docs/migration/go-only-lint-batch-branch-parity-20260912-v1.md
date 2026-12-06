**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HANDOVER — isolated qualification pending

# Ordinary lint batch parity

Original Python commit `85a15f6b7d384de321f7f049f718f984542ee1d0` accepts multiple
targets in ordinary lint as well as --commit-check. Follow-up
`1087451d5662b6266738c5a016e40068a7447b2f` formats that implementation and files a
release fragment; it adds no distinct batch behavior. At Go base636c06c the
target loading, whole-batch missing-path preflight and canonical resolved-path
deduplication already support multiple targets, but ordinary lint's argument
guard rejects them. Help already advertises file/directory ellipsis.

The change removes only that ordinary-mode single-target restriction. Empty
target lists still refuse; every missing target is reported before any grading
output. Existing per-target groups, deduplication and strict commit-mode
single-canonical-corpus admission remain unchanged. Like the historical ordinary
mode, ordinary lint does not gain commit-mode authority merely by accepting more
paths. Existing cross-corpus commit refusal tests remain applicable.

New tests compare both failing single-target reports byte-for-structure with the
batch, then directory plus file plus resolved symlink alias against those same
two controls. Both ordinary and commit modes require empty/missing batches to
refuse before producing any result. No tests/builds ran on the host; static
gofmt/diff checks only. Parent owns isolated qualification and integration.
