**Created:** 2026-10-29 · **Last-updated:** 2026-10-29 · **Status:** `ACTIVE`

# Operator direction, 29 Oct about 22:07 UTC: ITAM projects, Telegram as a shared integration, Rasa through the lens of a dark software factory

Received in chat. Verbatim:

> the itam class will be actually on tuesday, and it does not matter when the class ends, also the projects are 100% of the grade, and they will be graded by everyone (70% of the weight) and by me (30%), and yes, let's do telegram bots, as i've been wanting to use telegram also for our zeo and for our rasa stuff, in fact, it would be good if we have it in zeointegrations such that we can consume it, and for articles in rasa community, let's do our content on kimi and also on the latest mistral model, and we can think on them being parts of tools or similar while staying within our dark software factories. From now on, we will see all that we do at rasa through the lens of a dark software factory.

## 1. ITAM student projects (profrod-ops lead, zbs deck)

- **The class is Tuesday 3 Nov, not Monday 2 Nov.** It keeps the usual time unless profrod-ops finds otherwise in the course calendar. Shifted dates: outline for his yes Fri 30 Oct 12:00Z (unchanged); starter Sat 31 Oct 18:00Z (unchanged); freeze Mon 2 Nov 12:00Z; studio rehearsal Mon 2 Nov 18:00Z.
- **The end of term does not matter:** the milestones are not tied to a term end.
- **Grading:** the project is 100% of the grade. Everyone grades it (peer review, 70% of the weight) and he grades it (30%). The plan needs a peer-review procedure that students can run: a rubric (the existing 20-point checklist, adapted for peers), how each student is assigned projects to review, and how peer scores are combined.
- **Messenger:** Telegram bots; each student creates their own bot with their own Telegram account.

## 2. Telegram in zeointegrations (zeointegrations lead)

- One Telegram integration in the shared integrations package, which our own systems use: zeo (for example notices and the operator's agenda) and Rasa work. The bot token lives in ZEOconnect, never in a file; calls go through ZEOconnect.
- **Minimum surface:** send a message, receive updates (webhook or polling), and inline buttons for a reply. Tests never touch the real Telegram API.
- **Students:** the starter project for students stays self-contained, using their own bots. Our integration is for our systems, not a dependency of the student starter. If one shared building block helps both, profrod-ops and zeointegrations agree it.

## 3. Rasa: the dark-software-factory lens (rasa daily content, rasa-ops)

- Everything we do at Rasa is seen as a **dark software factory**: software produced by automated, agent-run pipelines with humans only at defined gates.
- **Next rasa.community articles:** our content on **Kimi** and on **the latest Mistral model**, treated as parts of tools or components inside such factories. The seat names each model exactly from the vendor's own primary page, with its date, and invents nothing. Brand separation holds: no Prof Rod material on Rasa properties.
- Existing Rasa plans (the newsletter, the clean-up and the agency series) are reread through this lens and adjusted where it changes the angle. They are not restarted.
