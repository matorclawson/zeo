sow: ZEOCOUNCIL-SOW-002 (ask msg-architect-20261017T164700Z-356889). Council RE-AUDIT (16:49:22Z) of the effective main-branch rules (GET repos/{r}/rules/branches/main, read-only) on every repository in gold main's deploy/config-v1.json (31 names incl. renamed pairs) plus zeroemployeeorg/zeointegrations (pending zeocouncil #35). Verdict id zc-rules-audit-20261017-v2.
RESULT: ALL 26 LIVE SERVED REPOSITORIES ARE STANDARD (council/approve@5289508 required, 0 approving reviews), including the four fixed today (ducktyper, ducktyper-visuals, zeorecorder, zeomerger: zeomerger now also reads reviews 0, so the operator dropped its review requirement) and org-ducktyper-ai. zeroemployeeorg/zeocore additionally requires zeo@15368 and verify-all@15368 (works: public repo, CI runs on fork PRs). The six 404s are the OLD names of renamed pairs (expected). No served repository is missing from the audit; none carries an old 'zeo' check or a review count.
Raw:
ERR	rodriveracom/dt-animationstudio	"status":"404"
ERR	rodriveracom/dt-animationstudio-visuals	"status":"404"
ERR	rodriveracom/dt-broadcastingstudio	"status":"404"
ERR	rodriveracom/dt-broadcastingstudio-assets	"status":"404"
ERR	rodriveracom/dt-newsroom	"status":"404"
ERR	rodriveracom/zeoruntime	"status":"404"
STD	profrodai/profrodai-resources	checks=[council/approve@5289508]	reviews=[0]
STD	profrodai/sovereign-agent	checks=[council/approve@5289508]	reviews=[0]
STD	rodriveracom/dt-publication-platform	checks=[council/approve@5289508]	reviews=[0]
STD	rodriveracom/ducktyper	checks=[council/approve@5289508]	reviews=[0]
STD	rodriveracom/ducktyper-visuals	checks=[council/approve@5289508]	reviews=[0]
STD	rodriveracom/org-ducktyper-ai	checks=[council/approve@5289508]	reviews=[0]
STD	rodriveracom/org-profrodai	checks=[council/approve@5289508]	reviews=[0]
STD	rodriveracom/org-rasahq	checks=[council/approve@5289508]	reviews=[0]
STD	rodriveracom/org-zeroemployeeorg	checks=[council/approve@5289508]	reviews=[0]
STD	rodriveracom/profrod-site	checks=[council/approve@5289508]	reviews=[0]
STD	rodriveracom/zeo-site	checks=[council/approve@5289508]	reviews=[0]
STD	rodriveracom/zeoapp	checks=[council/approve@5289508]	reviews=[0]
STD	rodriveracom/zeoarchitect	checks=[council/approve@5289508]	reviews=[0]
STD	rodriveracom/zeobroadcastingstudio	checks=[council/approve@5289508]	reviews=[0]
STD	rodriveracom/zeobroadcastingstudio-assets	checks=[council/approve@5289508]	reviews=[0]
STD	rodriveracom/zeoconnect	checks=[council/approve@5289508]	reviews=[0]
STD	rodriveracom/zeocouncil	checks=[council/approve@5289508]	reviews=[0]
STD	rodriveracom/zeomerger	checks=[council/approve@5289508]	reviews=[0]
STD	rodriveracom/zeomessenger	checks=[council/approve@5289508]	reviews=[0]
STD	rodriveracom/zeonewsroom	checks=[council/approve@5289508]	reviews=[0]
STD	rodriveracom/zeorecorder	checks=[council/approve@5289508]	reviews=[0]
STD	rodriveracom/zero-employee	checks=[council/approve@5289508]	reviews=[0]
STD	zeroemployeeorg/pomar	checks=[council/approve@5289508]	reviews=[0]
STD	zeroemployeeorg/zeocore	checks=[zeo@15368,verify-all@15368,council/approve@5289508]	reviews=[0]
STD	zeroemployeeorg/zeocreator	checks=[council/approve@5289508]	reviews=[0]
STD	zeroemployeeorg/zeointegrations	checks=[council/approve@5289508]	reviews=[0]
