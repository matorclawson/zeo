"""Build the pilot-5 ContentBrief by consuming the zeocreator 0.6.0 library (ducktyper-ops).
Evidence = verbatim excerpts of arXiv 2610.20563v1, each asserted present in the source text I read."""
import json, sys
from datetime import UTC, datetime, timedelta
from pathlib import Path
from zeo_core.tools import invoke_sync
from zeo_creator.capabilities.research_synthesis import ResearchSynthesisResponse
from zeo_creator.capabilities.create_content_brief import CreateContentBriefResponse
from zeo_creator.contracts.common import canonical_digest
from zeo_creator.contracts.editorial import EditorialAssignment
from zeo_creator.contracts.evidence import EvidenceItem, EvidenceQuery, ResearchWindow
from zeo_creator.contracts.production import AttestationPolicy, AttestationRequirement, ExtensionPayload
from zeo_creator.contracts.publications import PublicationProfile
from zeo_creator.registry import capability_registry
from zeo_creator.runtime import make_context

SRC = Path("forget.norm.txt").read_text(encoding="utf8")
NOW = datetime(2026, 10, 16, 5, 0, tzinfo=UTC)
URL = "https://arxiv.org/abs/2610.20563"
EXC = {
 "evidence_plateau": ("Abstract", "However, we find that all three strategies eventually plateau as the agents accumulate history. Each agent becomes anchored to its own past attempts, making fewer and smaller edits."),
 "evidence_forget": ("Abstract", "Periodically discarding the search state, including every agent’s session and the candidate history, and restarting from the best candidate found so far, unblocks the search and pushes the same budget further."),
 "evidence_results": ("Abstract", "The results show up to 15% improvement compared to parallel agents, and up to 39% compared to a single agent."),
 "evidence_limit_quote": ("Section 5", "For example, after 34 turns at 1,710 cycles, one single agent writes “I’ve reached the practical limit of this machine configuration” and proposes nothing."),
 "evidence_later_better": ("Section 5", "The same agent later reaches 1,644 cycles, and the team with forgetting reaches 1,077 cycles on the same task."),
 "evidence_task": ("Section 1", "optimizing a VLIW kernel (Anthropic Kernel Challenge; Anthropic, 2026)"),
 "evidence_lower_better": ("Figure 1", "VLIW kernel: cycles, lower is better"),
 "evidence_best_every_task": ("Section 1", "A team of four agents with forgetting is best on every task and improves on the strongest baseline by 1.9% to 15%"),
 "evidence_empty_turns": ("Section 5", "532 of 763 completed turns produce no candidate"),
 "evidence_borrowed_trick": ("Section 5", "The agent then reads a peer’s diff and borrows a small trick that simplifies its new code. The combined version reaches 1,136 cycles, the largest single improvement of the round"),
}
for k, (_, text) in EXC.items():
    assert text in SRC, f"excerpt not found in source: {k}"

base = json.loads(Path("newsroom-profrod-ai.json").read_text())["profile"]   # zeo-newsroom 0.1.0.dev0 policy, DRAFT_FOR_REVIEW
ORG, PUB = base["organization_id"], base["publication_id"]
# Derived for an Instagram comic: Newsroom's profile is a newsletter profile. Same policy text, plus the comic cast and channel.
profile = PublicationProfile(
    profile_id="profile_profrod_ai_instagram_comic", created_at=NOW, organization_id=ORG, publication_id=PUB,
    display_name=base["display_name"], audience_definition=base["audience_definition"],
    editorial_pillars=tuple(base["editorial_pillars"]), voice_rules=tuple(base["voice_rules"]) + ("Comic: very little text per slide; no jargon a newcomer would not know",),
    style_ref="profrod-visual-identity-v1", participant_refs=("profrod", "mator", "quackster"), default_channels=("instagram",),
    prohibited_topics=tuple(base["prohibited_topics"]),
    prohibited_claims=tuple(base["prohibited_claims"]) + ("Prof Rod ran this experiment", "proved", "agents always plateau", "the same agent reached 1,077 cycles", "forgetting caused the improvement for every agent", "Anthropic endorses, uses or recommends this work or any product"),
    cta_policy="The final slide invites the viewer to follow @profrodai; sources and qualifiers go in the caption and are never cited as support for the invitation.",
    approval_policy_ref=base["approval_policy_ref"])

class Source:
    def retrieve(self, query, publication):
        return tuple(EvidenceItem(
            evidence_id=eid, created_at=NOW, organization_id=publication.organization_id, publication_id=publication.publication_id,
            source_kind=query.source_kind, source_ref=f"arxiv:2610.20563v1#{loc.lower().replace(' ', '-')}", connection_ref=query.connection_ref,
            observed_at=NOW - timedelta(hours=2), author_or_origin="Tan, Zhou, Agrawal, Zhang, Chen, Mang, Lee, Jacob, Sen, Dimakis, Zaharia (UC Berkeley, Stanford, Bespoke Labs); preprint v1, 14 Oct 2026, not peer reviewed",
            title="Scaling Discovery Requires Forgetting", excerpt_or_summary=text, canonical_url=URL, publication_scope=publication.publication_id)
            for eid, (loc, text) in EXC.items())

reg = capability_registry()
window = ResearchWindow(starts_at=NOW - timedelta(days=1), ends_at=NOW)
rs = reg.get("creator.research_synthesis@1.0.0")
req = rs.request_model.model_validate({
    "organization_id": ORG, "publication": profile.model_dump(mode="json"), "research_window": window.model_dump(mode="json"),
    "queries": [EvidenceQuery(query_id="q_forgetting", source_kind="paper.preprint", connection_ref="manual.verified-excerpts", research_window=window, terms=("forgetting", "agents")).model_dump(mode="json")],
    "content_history_refs": [], "created_at": NOW.isoformat(), "revision": 1})
res = invoke_sync(rs, req, make_context(capability_name="research_synthesis", services={"creator.evidence_source": Source()}))
if not isinstance(res.data, ResearchSynthesisResponse): sys.exit("research_synthesis failed: " + res.human_message)
synthesis = res.data.synthesis

assignment = EditorialAssignment(
    assignment_id="assignment_pilot5_forgetting", created_at=NOW, organization_id=ORG, publication_id=PUB, content_kind="image.carousel",
    objective="Show builders that an agent which announces it has hit its limit may only be stuck on its own history",
    audience="A newcomer to AI agents reading on a phone (within Prof Rod's wider audience of people preparing for frontier-lab work)", desired_audience_action="Follow Prof Rod (@profrodai) for more plain-language lessons on working with AI agents",
    topic="Forgetting as a way to unblock AI agents", thesis="In a new preprint, an agent that announced it had reached its limit was later shown to have been far from it; the authors report that agents anchor on their past attempts and make smaller edits, and that a team which forgets everything except its best answer got further on the same budget.",
    hook="The agent that said it had hit the limit", evidence_refs=tuple(EXC), 
    novelty_rationale="Not checked against Prof Rod publication history; no newsroom history was supplied to this run.",
    relationship_to_other_assignments="Standalone pilot; no portfolio context supplied.", target_channels=("instagram",),
    brand_profile_ref=profile.reference, due_at=NOW + timedelta(days=2))

schema = json.loads(Path("internal-creative-brief.v1.schema.json").read_text())
ext = ExtensionPayload(namespace="com.profrod.production", schema_id="internal-creative-brief", schema_version="1.0.0",
    schema_digest=canonical_digest(schema), payload={"targets": ["comic-slides"], "brand": "profrod", "source_slug": "2027-agent-said-it-hit-the-limit"})
cb = reg.get("creator.create_content_brief@1.0.0")
reqb = cb.request_model.model_validate({
    "assignment": assignment.model_dump(mode="json"), "publication": profile.model_dump(mode="json"), "synthesis": synthesis.model_dump(mode="json"),
    "creative_direction": "Instagram carousel for newcomers on a phone: a short story with a clear setup, a turn and a payoff, told by Prof Rod with Mator and Quackster in their established voices. One idea per slide, very little text, no jargon unless a character explains it in a line. The cover asks a plain question. The final slide is a large, clear invitation to follow @profrodai. Source details, qualifiers (a preprint by researchers at UC Berkeley, Stanford and Bespoke Labs, the authors' own results, not peer reviewed or replicated) and links belong in the caption, not on the slides. The Anthropic Kernel Challenge is only the name of the task the paper used; imply no endorsement or product claim. Lower cycles is better. The 1,077-cycle result belongs to a team of four agents with forgetting, a different setup from the single agent; never imply the single agent reached it. Use the paper's own wording for causes: agents anchor on past attempts and make smaller edits.",
    "delivery_requirements": [AttestationRequirement(check_id="artifact.readable", policy=AttestationPolicy.REQUIRED).model_dump(mode="json"),
                              AttestationRequirement(check_id="content.claims-traceable", policy=AttestationPolicy.REQUIRED).model_dump(mode="json")],
    "producer_extension": ext.model_dump(mode="json"), "created_at": NOW.isoformat(), "content_revision": 1})
out = invoke_sync(cb, reqb, make_context(capability_name="create_content_brief"))
if not isinstance(out.data, CreateContentBriefResponse): sys.exit("create_content_brief failed: " + out.human_message)
brief = out.data.brief
Path("content-brief.pilot5.json").write_text(json.dumps(brief.model_dump(mode="json"), indent=2, ensure_ascii=False))
print(brief.brief_id, brief.content_kind, brief.content_digest, len(brief.evidence_claims))
