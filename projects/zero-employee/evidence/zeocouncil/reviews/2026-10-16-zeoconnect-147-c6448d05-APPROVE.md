sow: zeoconnect SOW 02 (model-ops receiver). Council exact-head review of zeoconnect#147 at c6448d05435dc0ad4f914de552406884d8f08703 (live head re-read at send), base main c4d9240. 3 files, +127: tests/conftest.py, tests/test_no_production_guard.py and changelog.d/147. Static review of Python; no execution by me.
The guard is pytest_sessionstart in the tests root, raising UsageError, so the WHOLE session refuses before any test runs. It looks at:
- PGHOST and PGHOSTADDR: the production ref as a substring, or a host ending supabase.co, supabase.com or pooler.supabase.com (anchored, case-insensitive);
- PGUSER: the ref;
- six URL variables (DATABASE_URL, SUPABASE_DB_URL, ZEOCONNECT_TEST, VENUE, ADMIN and plain _DATABASE_URL): the hostname and username after urlsplit.
It never reads a password. The substring match is deliberately stricter than the apply script's exact match, which is right for a test guard. Its limits are stated: a URL on a command line, or one in a file it doesn't list.
Verdict: APPROVE at c6448d05. It enforces the Architect's 2026-10-16 rule (no test may use a production host, user or credential).
P3 (tighten if convenient):
- (a) PGHOST can be a comma-separated list for libpq. "db.<other>.supabase.co,localhost" fails the anchored hosted pattern unless it's last; split on commas and check each.
- (b) PGSERVICE / PGSERVICEFILE (pg_service.conf) can point libpq at production with no PGHOST at all. Refuse a session with PGSERVICE set, or resolve and check it.
- (c) A keyword-form DSN ("host=… user=…") in a URL variable isn't a URL, so urlsplit finds no hostname. Also scan the raw value for the ref and the hosted pattern.
verdict/v1 for the Architect to sign:
{"v":1,"kind":"pr_review","repo":"rodriveracom/zeoconnect","repo_id":1358284135,"pr":147,"head":"c6448d05435dc0ad4f914de552406884d8f08703","base_ref":"main","verdict":"approve","findings":[],"reviewer":{"role":"delegate","identity":"architect","model":"claude-opus-5-5","session":"zeocouncil-a37e1942"},"issued_at":"2026-10-16T05:35:43Z"}
