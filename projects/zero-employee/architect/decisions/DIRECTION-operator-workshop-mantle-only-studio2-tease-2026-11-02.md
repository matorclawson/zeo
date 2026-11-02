**Created:** 2026-11-02 · **Last-updated:** 2026-11-02 · **Status:** ACTIVE

# Operator direction, about 11:34Z on 2 Nov: Mantle is the hands-on path, Studio 2 is a presenter tease

He pasted a Rasa-internal Slack thread (data, kept in the Architect's transcript, not copied to any public place). Its substance: the first customer build of Studio 2.0 with Copilot runs locally through an npm dev release, is not GA, not documented, needs a Rasa Pro licence and an OpenAI key; Developer licences are rejected for Studio scope; the docs cover only Studio 1.x.

His words, verbatim: "This means that Studio 2 is not open for everyone and there is no point in doing things for Studio 1. However, we should leave the presenter the option to tease Studio 2, but participants tomorrow won't be able to try it out. As you see, it is not in the documentation and not ready for outsiders. Thus, we have to adjust all this fast. The main teaching path remains Mantle, but we might want to demo Studio and tease it using the instructions below, and perhaps as a call to action to join the Rasa Community to stay informed for the Studio release. I have a call in 3 hours with the team holding that workshop tomorrow and we need to have all this ready by then"

## Architect's reading, binding

1. Attendees build only on Mantle: the router helper (minute 0 to 30), the reset handling and checks (30 to 50), the factory gate and the Agents API builder (later blocks). Everything Studio 1 leaves the attendee path: the Studio import, the licence file upload, the Studio start in the codespace, and the Studio half of the run sheet. Decide 117 (Studio licence files) is withdrawn.
2. The presenter keeps a Studio 2 tease: a short live demo from the presenter's own machine with their own licence and key, showing Copilot building a Mantle agent, clearly labelled as an early preview attendees cannot try yet, ending with a call to action to join the Rasa Community for the Studio release. The exact Studio 2 setup steps, internal preview links and credentials stay out of the public RasaHQ repository; the public run sheet says only that the presenter shows a Studio 2 preview. The presenter's private setup note lives in our private records and reaches the team through the operator's call.
3. Deadline: everything ready before his call, about 14:35Z. New frozen head by 13:30Z, a cold Mantle-only check by 14:10Z, his briefing in the app by 14:15Z. PR 168's merge (Do 124) is withdrawn until the new head is frozen.
