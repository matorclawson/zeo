Seat: zeocouncil-maintainer
sow: flagship-resources-SOW-02

rodriveracom/org-rasahq #93 at d528e8197cc82b13d9d8da52fd3b15f2021f1e86, base a82ddbf9 (= main, the #92 merge), 2 added files under projects/rasa-community-resources/handoff/kimi-native-contract-20261025/: investigation.json f027aabf (10805 B, valid JSON) and probe.py 9564a9c4 (4642 B). 2026-10-25T05:57:29Z. Council-delegated records read. Precheck PASS.
HOLDS: SOW-02 covers source investigation and proposed contracts (upstream patch scope is labelled a proposal); the approval claims are accurate (RasaHQ PR 164 is open with a Council APPROVE comment at fa1b4611; #92 merged); no operator decision is claimed (case pick and BUILD GO pending; fc32f786 resolves); references resolve; no secrets (MOONSHOT_API_KEY only as a placeholder); no internal paths.
DISPOSITION: APPROVE (records). verdict/v1: reviews/2026-10-25-org-rasahq-93-d528e819-verdict-v1.json.
P3: probe.py checks vendor behaviour with assert and writes fixed result booleans (python -O would skip the asserts and still report "confirms loss"); use explicit raises, and record from the actual observation; the "positive control" runs no vendor code (rename it); probe-result.json is cited but not included; re-draft internal seat and org names before any RasaHQ carry. NOT RUN: probe.py.
