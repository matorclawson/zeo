sow: ZBS-SOW-108
# Interim zeocouncil review: zeoconnect #124 at cc8f7f5f79b337a884df2aa74f92db114b331ab4 (one commit over my APPROVE at 94e6c973): APPROVE, exact head, 0 findings.
- cc8f7f5 touches app/names/issuer.py and its test only (+21/-5). No SQL changed, so the venue at 78bc951 still covers the migration bytes, and venue-124-run1.source now names it.
- The .attempt marker is created by os.open(O_WRONLY|O_CREAT|O_TRUNC, 0o600), not umask then chmod. (INFO: add O_NOFOLLOW; the state dir is private 0700, so this is defence in depth.)
- _sane_deadline: non-bool int/float, float() conversion with OverflowError refused (a huge integer is bad_request), then isfinite and at most now+600.
- SHA256SUMS-124c is 4/4 OK, and verify-124c starts with its head.
