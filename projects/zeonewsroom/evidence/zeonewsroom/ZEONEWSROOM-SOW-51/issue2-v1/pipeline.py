"""Issue 1 through Newsroom's real pipeline end, on a throwaway in-memory database.

The issue is hand-written (no model), so GenerationTrace says so. No human acceptance
exists yet, so the real path must refuse. The DRY RUN then records a labelled
non-human acceptance in a separate throwaway database only, to show the exact
create_draft request the real path will emit once the operator accepts. Nothing is
sent and nothing persists.
"""

import hashlib
import json
import subprocess
import sys
from datetime import UTC, datetime
from pathlib import Path

from zeo_core.integrations.hubspot.models import EmailDraft
from zeo_creator.contracts.common import canonical_digest, stable_id
from zeo_creator.contracts.newsletter import NewsletterIssueDraft
from zeo_creator.contracts.newsroom import GenerationTrace
from zeo_creator.contracts.production import ContentDocument

from zeo_newsroom.adapters.newsletter_delivery import HTML_SLOT, prepare_newsletter_draft
from zeo_newsroom.contracts import EditorialEventKind
from zeo_newsroom.editorial import EditorialLedger
from zeo_newsroom.newsletter import NewsletterQualityReview
from zeo_newsroom.publications import ORGANIZATION_ID
from zeo_newsroom.storage import NewsroomRepository

out = Path(sys.argv[1])
rasa = Path(sys.argv[2])
SOURCE_COMMIT = "14987cdc04ca3d387fc6655a62d3c6e8e27898dd"
CREATED = datetime(2026, 10, 15, 20, 0, tzinfo=UTC)
issue = json.loads((out / "issue.json").read_text())
html = (out / "issue.html").read_text()
plain = (out / "issue.txt").read_text()

# Each source piece's exact bytes at the commit the issue was written from.
source_digests = []
source_refs = []
for item in issue["items"]:
    slug = item["url"].rstrip("/").rsplit("/", 1)[1]
    raw = subprocess.run(
        ["git", "-C", str(rasa), "show", f"{SOURCE_COMMIT}:src/content/casebook/{slug}.md"],
        check=True,
        capture_output=True,
    ).stdout
    source_digests.append(hashlib.sha256(raw).hexdigest())
    source_refs.append(f"rasa.community@{SOURCE_COMMIT}:src/content/casebook/{slug}.md")

plan_ref = stable_id("hand_plan", "rasa.community", issue["issue"], *source_refs)
draft = NewsletterIssueDraft(
    created_at=CREATED,
    organization_id=ORGANIZATION_ID,
    publication_id="rasa",  # the registry's id until the PR-2 rename to rasa.community
    issue_draft_id=stable_id("newsletter_issue", "rasa", issue["issue"], canonical_digest(issue)),
    issue_plan_ref=plan_ref,
    subject=issue["subject"],
    preheader=issue["preheader"],
    html_content=ContentDocument(media_type="text/html", content=html),
    plain_text_content=ContentDocument(media_type="text/plain", content=plain),
    source_refs=tuple(source_refs),
    generation=GenerationTrace(
        strategy_ref="hand-written:zeonewsroom",
        strategy_version="issue-2",
        policy_version="rasa:DRAFT_FOR_REVIEW",
        input_digests=tuple(source_digests),
        model_ref=None,
    ),
)
review = NewsletterQualityReview(
    review_id=stable_id("newsletter_quality", draft.content_digest, "manual-gate-2026-10-15"),
    created_at=CREATED,
    organization_id=ORGANIZATION_ID,
    publication_id="rasa",
    input_refs=(draft.issue_draft_id,),
    issue_draft_ref=draft.issue_draft_id,
    issue_digest=draft.content_digest,
    manuscript_digest=canonical_digest(issue),
    evidence_digest=canonical_digest(source_digests),
    blocking_findings=(),
    word_count=len(plain.split()),
)

template = EmailDraft.model_validate(
    {
        "name": f"rasa.community newsletter {issue['issue']} (operator test, v1)",
        "subject": "replaced by the issue",
        "content": {
            "template_path": "PLACEHOLDER: the qualified template path",
            "widgets": {"PLACEHOLDER_rich_text_module": {"body": {"html": HTML_SLOT}}},
        },
        "from_name": "rasa.community",
        "from_email": "PLACEHOLDER-reply-to@zeo.ac",
        "subscription_id": "PLACEHOLDER-subscription-id",
        "office_location_id": "PLACEHOLDER-office-location-id",
        "audience": {"list_ids": ["PLACEHOLDER-operator-test-list-id"]},
    }
)


def stage(repository: NewsroomRepository) -> None:
    repository.create_schema()
    repository.save_artifact(draft.issue_draft_id, "newsletter-issue-draft", draft)
    repository.save_artifact(review.review_id, "newsletter-quality-review", review)


# 1. The real path, as it stands: no human acceptance exists, so it must refuse.
real = NewsroomRepository("sqlite+pysqlite:///:memory:")
stage(real)
try:
    prepare_newsletter_draft(
        repository=real, issue=draft, quality=review,
        connection_id="PLACEHOLDER-hubspot-connection", destination_template=template,
    )
    raise SystemExit("REAL PATH DID NOT REFUSE")
except ValueError as error:
    print("real path refuses:", error)

# 2. DRY RUN in a separate throwaway database: a labelled NON-human acceptance.
dry = NewsroomRepository("sqlite+pysqlite:///:memory:")
stage(dry)
EditorialLedger(dry).record(
    organization_id=ORGANIZATION_ID,
    publication_id="rasa",
    event_kind=EditorialEventKind.ACCEPTED,
    actor_ref="dry-run:zeonewsroom",
    actor_role="editor",
    target_ref=draft.issue_draft_id,
    rationale="DRY RUN ONLY. Not a human verdict. Shows the request the real path emits.",
    patch={"issue_digest": draft.content_digest, "quality_review_ref": review.review_id},
    created_at=CREATED,
    human_participation_ref="DRY-RUN-NOT-A-HUMAN-VERDICT",
)
handoff = prepare_newsletter_draft(
    repository=dry, issue=draft, quality=review,
    connection_id="PLACEHOLDER-hubspot-connection", destination_template=template,
)
request = handoff.request.model_dump(mode="json")
(out / "create-draft-request.DRY-RUN.json").write_text(
    json.dumps(request, indent=2, ensure_ascii=False) + "\n"
)
summary = {
    "issue_draft_id": draft.issue_draft_id,
    "issue_digest": draft.content_digest,
    "quality_review_ref": review.review_id,
    "operation_id": request["operation_id"],
    "idempotency_key": request["idempotency_key"],
    "sends_email": handoff.sends_email,
    "requires_runtime_approval": handoff.requires_runtime_approval,
    "acceptance_needed": {
        "event_kind": "ACCEPTED",
        "target_ref": draft.issue_draft_id,
        "patch": {"issue_digest": draft.content_digest, "quality_review_ref": review.review_id},
    },
}
(out / "pipeline-summary.json").write_text(json.dumps(summary, indent=2) + "\n")
print(json.dumps(summary, indent=2))
