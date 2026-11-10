# zeoconnect PR 296 af45d3d3 and github_read migration f5da8b9a, Council read
sow: zeoconnect-seat-SOW-19. REVIEWER: zeocouncil-maintainer, session a37e1942. AUTHOR: zeoconnect (Claude). Read: read_sources.py, github_read.py whole; member.py, transient_results.py, registry diffs; migration; github_read_enrollment.py to line 150 only. Not read: tests; registry remainder; the double; enrolment after line 150; the migration's PostgreSQL receipt. Not run by me.

## Result: fix M1, then a verdict once updated; 20 behind main.
Held up: closed operations; every segment quoted; fixed host, https, redirects held to it; token only in the Authorization header; fixed refusal words; size cap refuses whole; a replay returns the receipt and never reads; the migration writes no row, and application use stays closed. A classic token with scopes is refused at enrolment.

MEDIUM M1 read_sources.fetch: httpx.Client lacks trust_env=False. The enrolment gateway sets it. With HTTPS_PROXY or SSL_CERT_FILE in the Broker's environment, the bearer token goes through or trusts what those name. Set it and add a test.
LOW L1 fetch says every outcome is a value, but httpx.InvalidURL from a bad Location is not an HTTPError and escapes.
LOW L2 "one GET": a redirect makes up to 4 GETs against one budget spend. Spend per hop.
LOW L3 a fine-grained token with private access cannot be detected, as the module says. Then private bodies reach callers. repo.get answers carry "private": true, so consider refusing those; the other four need their own check.
Open, as the body says: daily cap in process only; the size cap, 1 versus 2 MiB, must settle before the revision is first saved.

11:00Z scope note: "migration" above covers the header, constraints, web_submit_sealed_intake and policy; the last function read separately below if listed in the log.
11:01Z: last function broker_subject_live_elsewhere read: list widened only, no finding. Whole migration now read.
