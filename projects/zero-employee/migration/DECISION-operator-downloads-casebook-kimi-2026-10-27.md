**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** ACTIVE · **Decided by:** the operator, about 00:41Z · **Recorded by:** the Architect at 00:41Z

# DECISION: two downloads approved; Casebook episode 1 with Kimi K3.1 Pro, in two forms

## The operator's words, verbatim
> "yes, the integrations seat may download python-docx" "yes, install llama.cpp, PaddleOCR and Unstructured in the seat folder on ENG-UK", for the casebook with kimi k3.1 pro, two things, one is we got this as feedback: "we don't actually recommend to use high / medium reasoning effort for the orchestrator LLMs since we need them to be fast. Did you try K3.1 Pro with no reasining?" so, we should on one side circumvent the problems with mantle and kimi by following that, but also we can have in addition to that kimi as a separate mcp tool that we demo and thus, become independent of mantle, so it could be kimi as suggested on mantle, and kimi full as a tool

## Decided
1. **zeointegrations: python-docx, approved.**
   - Three files from PyPI: python-docx 1.2.0, and lxml 6.1.1 for Python 3.12 and 3.14.
   - Each is accepted only if its sha256 equals zeocore's lockfile entry.
   - For tests only, in the seat's own environment on ENG-UK.
2. **Class tools: llama.cpp, PaddleOCR and Unstructured, approved.**
   - Installed in the class seat's own folder on ENG-UK. No system-wide install.
   - Pinned versions with recorded sha256, and nothing else.
   - Through a zeo-rt-sched slot after the Rasa admission.
   - The owner is profrod-ops, with zbs running the class demos.
3. **Casebook episode 1: Kimi K3.1 Pro**, the newsroom's case ("Build a customer-support agent with Kimi K3.1 Pro that never announces a handoff no desk accepted"). Two forms:
   - (a) **Kimi as Mantle's orchestrator, with reasoning off.** This follows the Rasa feedback: do not use high or medium reasoning effort for orchestrator LLMs, because they must be fast. It works around tonight's Mantle and Kimi problems.
   - (b) **Kimi "full", with reasoning, as a separate MCP tool** that the episode demonstrates on its own, so the demo does not depend on Mantle.
4. **The key:** MOONSHOT_API_KEY goes in /Volumes/AIPEMedia1/code/rasahq/rasa-community-resources/.env, added by the operator. It is absent at the time of this record. It is read in place, never copied or printed.

## Owners
- zeonewsroom: the episode.
- rasa: the Mantle configuration, reasoning off.
- zeocore: the MCP tool, under zeocore-first for public and class work.
- zeointegrations: python-docx.
- profrod-ops with zbs: the class tools.
