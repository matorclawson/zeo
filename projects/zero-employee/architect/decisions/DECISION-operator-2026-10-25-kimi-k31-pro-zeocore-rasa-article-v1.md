**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `ACTIVE`

# Operator decision: Kimi K3.1 Pro goes into zeocore and Rasa, then gets its own article and video

## The operator's words

At about 00:45Z on 25 Oct: "for kimi, let's instead add support for it on zeocore and let's use it in rasa, then we can have a dedicated article of kimi k3.1 pro using rasa and that becomes a good newsjacking topic where we can also do a video, etc, let's think here on a good angle that is relevant for a broader audience unfamiliar with rasa, perhaps keeping with our arch of software factories"

## What this decides

1. **Rasa issue 1 does not carry Kimi.** The r19 content stands; the r20-kimi variant is discarded.
2. **zeocore:** Kimi K3.1 Pro (Moonshot) becomes a model entry in src/zeo_core/integrations/llms on the existing OpenAI-compatible client. This is not a new provider package, which respects the operator's 24 Oct rule. If it needs its own client, it goes to zeointegrations instead. There is no new dependency. The key travels only through custody, and the tests use the mock client.
3. **Rasa:** the same Rasa assistant runs on Kimi K3.1 Pro and on its current model, through Rasa's officially supported LLM configuration. rasa-bench measures both on the same scenarios: pass rate, latency and cost per conversation, all measured, never estimated.
4. **Key:** the operator adds the Moonshot key in ZEOconnect. Nobody asks him for it or prints it. Nothing calls the real API before then.
5. **Article and video:** a dedicated piece follows the measurements.

## Proposed angle (awaiting the operator's pick)

"Swap the part, keep the line." A software factory does not rebuild its line when a better part ships; it swaps the part, reruns quality control, and ships if the numbers hold. One experiment: a working Rasa assistant, its model swapped for Kimi K3.1 Pro in an afternoon, the same tests rerun, published as what held, what broke, and the cost per conversation. Rasa is the line, not the subject. Open weights are described as "promised" until they are released.

## Owners

- **zeocore:** the model entry. Plan due 25 Oct 08:00Z.
- **rasa and rasa-bench:** the assistant and the measurements. Plan due 25 Oct 08:00Z.
- **zeonewsroom with profrod:** the article, after the numbers exist.
- **zbs:** the video, after the numbers exist.
