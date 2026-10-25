**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `ACTIVE`

# Operator decision: Kimi K3.1 Pro opens a casebook series, "Build X for Y with model Z"

This supersedes DECISION-operator-2026-10-25-kimi-k31-pro-zeocore-rasa-article-v1.md, which is on the records branch at f122b21f. That earlier text planned a two-model comparison inside Rasa. The operator rejected that framing.

## The operator's words, in order, all on 25 Oct before 00:51Z

1. "for kimi, let's instead add support for it on zeocore and let's use it in rasa, then we can have a dedicated article of kimi k3.1 pro using rasa and that becomes a good newsjacking topic where we can also do a video, etc, let's think here on a good angle that is relevant for a broader audience unfamiliar with rasa, perhaps keeping with our arch of software factories"
2. On a model-swap angle: "not all models might necessarily work with rasa, so the issue might be on the rasa side and not on the model side, thus, this would put rasa in a negative light ... assume that the world does not care about rasa, they care about software factories, rasa just happens to be one technology"
3. On a factory-onboarding angle: "would you watch that on youtube? ... it must be educational and work well through organic search"
4. "we have in rasa-community this massive case book of over 60 cases by industry and by topic, lets take then one of them and use kimi to build it, and rasa happens to be the tool to build it, and we should build it with our software factory, this way we can continue the casebook but with other models 'build X for Y with model ABC'"
5. "22 already have text builds, but those are kinda lame, the quality is rather low and not necessarily something someone would be excited about, there is a lot of work there to improve them"

## What this decides

1. **Rasa issue 1 does not carry Kimi.** The r19 content stands.
2. **zeocore support for Kimi K3.1 Pro.** It is a model entry on the existing OpenAI-compatible client, not a new provider package. zeocore #189 holds it and is in council review.
3. **The series.** Each episode is one case from the casebook (rasa-community-resources tutorials/rasa-ai-team-casebook, 62 cases), built end to end by our software factory with a named model. Rasa is the tool. The factory line is the normal one: ticket, build, full gate, zeoreviewer, council, merge.
4. **A new flagship standard.** The 22 existing text builds and 9 voice builds are too weak to be the face of the series. Episode 1 sets the new standard and the old builds are upgraded to it later. The standard covers:
   - something a viewer can see and try;
   - a story on screen;
   - a believable back end;
   - a tutorial to copy rather than an assessment;
   - content-ready assets.

   The operator judges the demo with his own eyes.
5. **Framing.** There is no model-against-model or Rasa-against-anything story. Nothing publishes before the build passes. A weak run never reads as Rasa's fault.
6. **Key.** The operator adds the Moonshot key in ZEOconnect. Nothing calls the real API before then.

## Open, awaiting the operator

- **Episode 1 case.** The recommendation was contextual-handoff. zeonewsroom's search check says handoff is weak as a search term, while "build a customer-support agent" and the model name carry the search. Its proposed title is "Build a customer-support agent with Kimi K3.1 Pro that never announces a handoff no desk accepted": https://github.com/rodriveracom/org-zeroemployeeorg/blob/64db516f3713bade192bbde1af28f773b46313db/projects/zeonewsroom/design/CASEBOOK-EP1-SEARCH-DEMAND-AND-OUTLINE.md
- **The pace of upgrading the 22.**

## Owners

- **zeocore:** the model entry.
- **rasa:** the build and the one-page flagship standard.
- **rasa-bench:** the case-build harness run.
- **zeonewsroom with profrod:** the article.
- **zbs:** the video.
