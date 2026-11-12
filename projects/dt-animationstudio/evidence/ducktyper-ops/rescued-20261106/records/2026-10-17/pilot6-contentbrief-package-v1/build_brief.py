"""Build the pilot-6 ContentBrief by consuming the zeocreator 0.6.0 library (ducktyper-ops).
Evidence = verbatim excerpts of arXiv 2610.20518v1, each asserted present in the source text I read."""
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

SRC = Path("paper.norm.txt").read_text(encoding="utf8")
NOW = datetime(2026, 10, 17, 5, 0, tzinfo=UTC)
URL = "https://arxiv.org/abs/2610.20518"
EXC = {
 "evidence_gaia_70": ("Abstract", "a population of specialized developers whose individual agents do not exceed 35% accuracy reaches 70% when their agents are combined in an MDA."),
 "evidence_median_12": ("Abstract", "This MDA performs 12 percentage points above the median general-purpose SDA built with several times each specialist’s development budget."),
 "evidence_best_3": ("Section 1", "the MDA is 12 percentage points better than the median and 3 points above the best SDA."),
 "evidence_complementary": ("Section 1", "a single developer can develop a complementary agent specifically for an MDA to raise its accuracy from 40 to 53%, even if the agent in isolation achieves only 19%."),
 "evidence_sealqa": ("Section 1", "On SealQA (Pham et al., 2025), where tasks are entirely web search, MDAs can perform worse than SDA baselines at higher cost."),
 "evidence_validation": ("Section 1", "Our work cannot replace the real-world deployment and validation of MDAs"),
 "evidence_simulated": ("Section 4", "we represent the developer ecosystem using a meta-agent pipeline that spawns developers and automatically generates SDAs under a fixed budget."),
 "evidence_preliminary": ("Abstract", "Put together, our results make a preliminary case for MDAs as a new scaling axis"),
 "evidence_not_all_settings": ("Page 12", "It is unlikely that an MDA is superior to SDAs in all settings."),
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
    prohibited_claims=tuple(base["prohibited_claims"]) + ("Prof Rod ran this experiment", "proved", "real companies or real developers were tested", "specialist agents always beat generalists", "combining agents always helps", "Princeton University or UC Berkeley endorses any product", "Anthropic or OpenAI endorses, uses or recommends this work"),
    cta_policy="The final slide invites the viewer to follow @profrodai; sources and qualifiers go in the caption and are never cited as support for the invitation.",
    approval_policy_ref=base["approval_policy_ref"])

class Source:
    def retrieve(self, query, publication):
        return tuple(EvidenceItem(
            evidence_id=eid, created_at=NOW, organization_id=publication.organization_id, publication_id=publication.publication_id,
            source_kind=query.source_kind, source_ref=f"arxiv:2610.20518v1#{loc.lower().replace(' ', '-')}", connection_ref=query.connection_ref,
            observed_at=NOW - timedelta(hours=2), author_or_origin="Hanjie, Jimenez, Wang, Narasimhan (Princeton University, UC Berkeley); preprint v1, 14 Oct 2026, not peer reviewed",
            title="The Wealth of Agents: Scaling Agentic AI Across Developers", excerpt_or_summary=text, canonical_url=URL, publication_scope=publication.publication_id)
            for eid, (loc, text) in EXC.items())

reg = capability_registry()
window = ResearchWindow(starts_at=NOW - timedelta(days=1), ends_at=NOW)
rs = reg.get("creator.research_synthesis@1.0.0")
req = rs.request_model.model_validate({
    "organization_id": ORG, "publication": profile.model_dump(mode="json"), "research_window": window.model_dump(mode="json"),
    "queries": [EvidenceQuery(query_id="q_specialists", source_kind="paper.preprint", connection_ref="manual.verified-excerpts", research_window=window, terms=("multi-developer", "agents")).model_dump(mode="json")],
    "content_history_refs": [], "created_at": NOW.isoformat(), "revision": 1})
res = invoke_sync(rs, req, make_context(capability_name="research_synthesis", services={"creator.evidence_source": Source()}))
if not isinstance(res.data, ResearchSynthesisResponse): sys.exit("research_synthesis failed: " + res.human_message)
synthesis = res.data.synthesis

assignment = EditorialAssignment(
    assignment_id="assignment_pilot6_specialists", created_at=NOW, organization_id=ORG, publication_id=PUB, content_kind="image.carousel",
    objective="Show builders that several small specialist agents, combined, can beat a bigger generalist, and that this was tested in a simulation and has a case where it fails",
    audience="A newcomer to AI agents reading on a phone (within Prof Rod's wider audience of people preparing for frontier-lab work)", desired_audience_action="Follow Prof Rod (@profrodai) for more plain-language lessons on working with AI agents",
    topic="Combining specialist AI agents built by different developers", thesis="In a new preprint, a simulated population of developers each built an agent scoring 35% or less on a general benchmark; combined, the agents reached 70%, above the median generalist, which was built with several times each specialist’s budget (the total budget was the same). The same paper reports a benchmark built mainly around web search (SealQA) where combining did worse and cost more, and its authors say real-world validation is still needed.",
    hook="Nobody on the team is good at everything", evidence_refs=tuple(EXC),
    novelty_rationale="Not checked against Prof Rod publication history; no newsroom history was supplied to this run.",
    relationship_to_other_assignments="Standalone pilot; no portfolio context supplied.", target_channels=("instagram",),
    brand_profile_ref=profile.reference, due_at=NOW + timedelta(days=2))

schema = json.loads(Path("internal-creative-brief.v1.schema.json").read_text())
ext = ExtensionPayload(namespace="com.profrod.production", schema_id="internal-creative-brief", schema_version="1.0.0",
    schema_digest=canonical_digest(schema), payload={"targets": ["comic-slides"], "brand": "profrod", "source_slug": "2028-specialists-beat-the-generalist"})
cb = reg.get("creator.create_content_brief@1.0.0")
reqb = cb.request_model.model_validate({
    "assignment": assignment.model_dump(mode="json"), "publication": profile.model_dump(mode="json"), "synthesis": synthesis.model_dump(mode="json"),
    "creative_direction": "Instagram carousel for newcomers on a phone: a short story with a clear setup, a turn and a payoff, told by Prof Rod with Mator and Quackster in their established voices. One idea per slide, very little text, no jargon unless a character explains it in a line. The cover asks a plain question. The turn must include the case where combining agents did worse (a benchmark built mainly around web search, SealQA), so the payoff is honest. The final slide is a large, clear invitation to follow @profrodai. Source details, qualifiers (a preprint by researchers at Princeton University and UC Berkeley; the developers were simulated by a meta-agent pipeline, not real companies; the authors say real-world validation is still needed) and links belong in the caption, not on the slides. Numbers: specialists at 35% or less each, combined 70%, 12 points above the median generalist, 3 points above the best; never say all generalists were beaten.",
    "delivery_requirements": [AttestationRequirement(check_id="artifact.readable", policy=AttestationPolicy.REQUIRED).model_dump(mode="json"),
                              AttestationRequirement(check_id="content.claims-traceable", policy=AttestationPolicy.REQUIRED).model_dump(mode="json")],
    "producer_extension": ext.model_dump(mode="json"), "created_at": NOW.isoformat(), "content_revision": 1})
out = invoke_sync(cb, reqb, make_context(capability_name="create_content_brief"))
if not isinstance(out.data, CreateContentBriefResponse): sys.exit("create_content_brief failed: " + out.human_message)
brief = out.data.brief
Path("content-brief.pilot6.json").write_text(json.dumps(brief.model_dump(mode="json"), indent=2, ensure_ascii=False))
print(brief.brief_id, brief.content_kind, brief.content_digest, len(brief.evidence_claims))
