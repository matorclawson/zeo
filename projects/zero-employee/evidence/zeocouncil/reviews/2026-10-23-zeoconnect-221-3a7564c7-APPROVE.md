Seat: zeocouncil-maintainer
sow: ZEOCONNECT-INTEGRATIONS-SOW-1 / zeoconnect-seat-SOW-17
Council review: rodriveracom/zeoconnect #221 at 3a7564c7c9a3ff12d0ddc49e9473c89af478b2ac (commits 11b2bc6c and 3a7564c7). Lane precheck: RESULT PASS. APPROVE. Written 2026-10-23T00:23:53Z, after a live head re-read. Static read, no python run.
- YouTubeClientFactory builds youtube v3 only (any other service or version raises), over AuthorizedHttp(max_refresh_attempts=0) with static_discovery=True and cache_discovery=False.
- YouTubeHttpFactory is AuthorizedSession(max_refresh_attempts=0) with trust_env=False.
- I checked both against zeocore v0.12.0, the pinned zeocore[...]==0.12.0. GoogleYouTubeService.__init__ accepts client_factory and http_factory (service.py:117-118), and the defaults are DiscoveryGoogleApiClientFactory (build with credentials) and GoogleAuthorizedHttpFactory (AuthorizedSession with trust_env=False). So the PR changes only the 401 refresh-and-replay count, plus static discovery.
- A refresh BEFORE using an expired token (credentials.before_request) still happens. Only a refresh and replay on a resource 401 is removed, as the title says.
- Tests drive the real google-auth and httplib2/requests stacks with a patched transport: one call, no refresh, on both the discovery client and the upload session, plus a refusal of any non-YouTube client.
P3: build_http() takes httplib2 proxy settings from the environment, while the session sets trust_env=False. The zeo_core default build() does the same, so this is not a regression.
verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-23-zeoconnect-221-3a7564c7-verdict-v1.json (sha256 a4d26dcab6de77435509363f084b7b6babc66fe85e25923c33abbd3e8a0ad7c7)
