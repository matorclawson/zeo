sow: ZEOCOUNCIL-SOW-002 (ask msg-architect-20261017T161238Z-cce1c9). Council AUDIT of the effective main-branch rules (GET repos/{r}/rules/branches/main and repos/{r}/rulesets, read-only, ~16:2xZ) on every repository in gold main's deploy/config-v1.json (31 names incl. renamed pairs) plus zeroemployeeorg/zeointegrations (pending zeocouncil #35). Verdict id zc-rules-audit-20261017-v1.
STANDARD: required status check council/approve from integration 5289508, a pull_request rule with 0 required approving reviews.
NON-STANDARD (4):
- rodriveracom/ducktyper (ruleset 21196763 'main'): council/approve@5289508 BUT 1 required approving review. This is why ducktyper PR 325 sits blocked with 0 reviews. Fix: reviews 0.
- rodriveracom/ducktyper-visuals (ruleset 23965025): NO council/approve; 1 required review. Fix: add council/approve@5289508, reviews 0.
- rodriveracom/zeorecorder (ruleset 24813844): NO council/approve; 1 required review. Fix: add council/approve@5289508, reviews 0.
- rodriveracom/zeomerger (ruleset 24906888): NO council/approve; 1 required review. Fix: the same, UNLESS you deliberately keep the merger's own repo outside zeomerger's reach (a human review gate on the code that merges everything is defensible); say which.
INFO (standard plus CI, works): zeroemployeeorg/zeocore requires zeo@15368, verify-all@15368 AND council/approve@5289508, reviews 0 (public repo: Actions run on fork PRs, and they pass, e.g. #135).
STANDARD (as audited): profrodai/profrodai-resources, profrodai/sovereign-agent, rodriveracom/dt-publication-platform, rodriveracom/org-ducktyper-ai (fixed today), rodriveracom/org-profrodai, rodriveracom/org-rasahq, rodriveracom/org-zeroemployeeorg, rodriveracom/profrod-site, rodriveracom/zeo-site, rodriveracom/zeoapp, rodriveracom/zeoarchitect, rodriveracom/zeobroadcastingstudio, rodriveracom/zeobroadcastingstudio-assets, rodriveracom/zeoconnect, rodriveracom/zeocouncil, rodriveracom/zeomessenger, rodriveracom/zeonewsroom, rodriveracom/zero-employee, zeroemployeeorg/pomar, zeroemployeeorg/zeocreator, zeroemployeeorg/zeointegrations.
NOT FOUND (404; the old names of renamed pairs, expected): rodriveracom/dt-animationstudio, dt-animationstudio-visuals, dt-broadcastingstudio, dt-broadcastingstudio-assets, dt-newsroom, zeoruntime (their new names above audit standard or non-standard as listed).
Raw: one line per repo below.
OK	profrodai/profrodai-resources	profrodai/profrodai-resources public 1346726202	checks=[council/approve@5289508]	pr_rule=1	reviews=[0]
OK	profrodai/sovereign-agent	profrodai/sovereign-agent public 1219569035	checks=[council/approve@5289508]	pr_rule=1	reviews=[0]
ERR	rodriveracom/dt-animationstudio	{"message":"Not Found","documentation_url":"https://docs.github.com/rest/repos/repos#get-a-repository","status":"404"}gh: Not Found (HTTP 404)	{"message":"Not Found
ERR	rodriveracom/dt-animationstudio-visuals	{"message":"Not Found","documentation_url":"https://docs.github.com/rest/repos/repos#get-a-repository","status":"404"}gh: Not Found (HTTP 404)	{"message":"N
ERR	rodriveracom/dt-broadcastingstudio	{"message":"Not Found","documentation_url":"https://docs.github.com/rest/repos/repos#get-a-repository","status":"404"}gh: Not Found (HTTP 404)	{"message":"Not Fo
ERR	rodriveracom/dt-broadcastingstudio-assets	{"message":"Not Found","documentation_url":"https://docs.github.com/rest/repos/repos#get-a-repository","status":"404"}gh: Not Found (HTTP 404)	{"message":
ERR	rodriveracom/dt-newsroom	{"message":"Not Found","documentation_url":"https://docs.github.com/rest/repos/repos#get-a-repository","status":"404"}gh: Not Found (HTTP 404)	{"message":"Not Found","docu
OK	rodriveracom/dt-publication-platform	rodriveracom/dt-publication-platform private 1422473698	checks=[council/approve@5289508]	pr_rule=1	reviews=[0]
OK	rodriveracom/ducktyper	rodriveracom/ducktyper private 1159694060	checks=[council/approve@5289508]	pr_rule=1	reviews=[1]
OK	rodriveracom/ducktyper-visuals	rodriveracom/ducktyper-visuals private 1386413285	checks=[]	pr_rule=1	reviews=[1]
OK	rodriveracom/org-ducktyper-ai	rodriveracom/org-ducktyper-ai private 1305925774	checks=[council/approve@5289508]	pr_rule=1	reviews=[0]
OK	rodriveracom/org-profrodai	rodriveracom/org-profrodai private 1310247074	checks=[council/approve@5289508]	pr_rule=1	reviews=[0]
OK	rodriveracom/org-rasahq	rodriveracom/org-rasahq private 1354214339	checks=[council/approve@5289508]	pr_rule=1	reviews=[0]
OK	rodriveracom/org-zeroemployeeorg	rodriveracom/org-zeroemployeeorg private 1271719396	checks=[council/approve@5289508]	pr_rule=1	reviews=[0]
OK	rodriveracom/profrod-site	rodriveracom/profrod-site private 1312757695	checks=[council/approve@5289508]	pr_rule=1	reviews=[0]
OK	rodriveracom/zeo-site	rodriveracom/zeo-site private 1312759138	checks=[council/approve@5289508]	pr_rule=1	reviews=[0]
OK	rodriveracom/zeoapp	rodriveracom/zeoapp private 1376428358	checks=[council/approve@5289508]	pr_rule=1	reviews=[0]
OK	rodriveracom/zeoarchitect	rodriveracom/zeoarchitect private 1412554656	checks=[council/approve@5289508]	pr_rule=1	reviews=[0]
OK	rodriveracom/zeobroadcastingstudio	rodriveracom/zeobroadcastingstudio private 1375044344	checks=[council/approve@5289508]	pr_rule=1	reviews=[0]
OK	rodriveracom/zeobroadcastingstudio-assets	rodriveracom/zeobroadcastingstudio-assets private 1402186799	checks=[council/approve@5289508]	pr_rule=1	reviews=[0]
OK	rodriveracom/zeoconnect	rodriveracom/zeoconnect private 1358284135	checks=[council/approve@5289508]	pr_rule=1	reviews=[0]
OK	rodriveracom/zeocouncil	rodriveracom/zeocouncil private 1414798797	checks=[council/approve@5289508]	pr_rule=1	reviews=[0]
OK	rodriveracom/zeomerger	rodriveracom/zeomerger private 1414997236	checks=[]	pr_rule=1	reviews=[1]
OK	rodriveracom/zeomessenger	rodriveracom/zeomessenger private 1411750493	checks=[council/approve@5289508]	pr_rule=1	reviews=[0]
OK	rodriveracom/zeonewsroom	rodriveracom/zeonewsroom private 1358566111	checks=[council/approve@5289508]	pr_rule=1	reviews=[0]
OK	rodriveracom/zeorecorder	rodriveracom/zeorecorder private 1412382174	checks=[]	pr_rule=1	reviews=[1]
ERR	rodriveracom/zeoruntime	{"message":"Not Found","documentation_url":"https://docs.github.com/rest/repos/repos#get-a-repository","status":"404"}gh: Not Found (HTTP 404)	{"message":"Not Found","docum
OK	rodriveracom/zero-employee	rodriveracom/zero-employee private 1328057021	checks=[council/approve@5289508]	pr_rule=1	reviews=[0]
OK	zeroemployeeorg/pomar	zeroemployeeorg/pomar public 1382567082	checks=[council/approve@5289508]	pr_rule=1	reviews=[0]
OK	zeroemployeeorg/zeocore	zeroemployeeorg/zeocore public 1337139177	checks=[zeo@15368,verify-all@15368,council/approve@5289508]	pr_rule=1	reviews=[0]
OK	zeroemployeeorg/zeocreator	zeroemployeeorg/zeocreator public 1357757063	checks=[council/approve@5289508]	pr_rule=1	reviews=[0]
