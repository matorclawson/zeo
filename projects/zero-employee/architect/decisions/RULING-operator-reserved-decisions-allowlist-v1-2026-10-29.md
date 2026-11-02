**Created:** 2026-10-29 · **Last-updated:** 2026-10-29 · **Status:** `ACTIVE`

# Ruling: the operator's named reserved decisions under operator.act (closed list, v1)

Asked by zeoapp at 21:43 UTC (msg-zeoapp-app-operator-act-named-reserved-decisions-source-20261029) for the Friday 30 Oct 12:00Z council design. It is drawn from the operator's standing rules on record (gold tags under RULING-471, production deploys with him present, vendor applications only he submits, spending, brand separation, outside organisations). The list is closed. A decision not on it is not an operator.act action. Additions come only by a dated revision of this file, citing the operator's own words.

| action id | what he decides | scope |
|---|---|---|
| `decision.publishing_notice` | How he is told about a scheduled public post, and how long a post is held | all properties |
| `decision.public_release` | Releasing his own content publicly (a post, issue, video or page) | per property |
| `decision.spend` | Any money commitment (a plan, credits, a monthly limit) | all |
| `decision.repo_visibility` | Making a repository public, or private again | all repositories |
| `decision.production_go` | The go for a production deploy or switch-on that needs him present | all services |
| `decision.gold_tag` | Promoting to gold (RULING-471) | all repositories |
| `decision.external_application` | Submitting a vendor or app-review application, or accepting vendor terms | all vendors |
| `decision.outside_org_write` | A write in an organisation we do not own (for example RasaHQ): pull requests, edits, deletions | per organisation |
| `decision.brand_rule` | A brand rule of one of his properties | per property |

Plus the eight interventions (locate_work, request_checkpoint, request_update, explain_blocker, request_unblock, verify_delivery, request_recovery_plan, escalate), and `review.own_content`, his approval of his own content. That approval binds work_id@revision.

Each action passes the D1 person check (his configured ZEOconnect subject) on every call. Free text never maps to an action id. An unknown id is refused.
