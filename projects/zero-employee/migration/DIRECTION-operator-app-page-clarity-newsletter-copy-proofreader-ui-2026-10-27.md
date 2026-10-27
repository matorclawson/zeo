**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** `ACTIVE`

# Operator direction, 27 Oct about 04:44Z: no confusing clicks; newsletter copy as a shareable markdown link first; a proofreader UI in app.zeo.ac

## The operator's words (verbatim)

> operator here, what you're asking me to do is just too confusing as they all look the same. I won't change anything there until this page https://connect.zeo.ac/applications/app_ee68bb5a-a3fc-42d4-a593-92db7b1818b8 has become more intuitive and easier to understand what is happening. also, this [the r24 subject, headline and preview line] is really sloppy, before generating the newsletter in hubspot, first provide the full copy of the nl in markdown in a link in the org such that i can share it externally. That's why we urgently need in app.zeo.ac a UI for dt-proofreader, where we had said we want something like grammarly.com, we need to have these previews that can be shared with others before they are finally fully rendered

## What is decided

1. **The untick step is withdrawn.** No operator click on that application page until the page explains itself.
   - zeofetch handles the two connections in code: it selects by its pinned connection id (con_098afbde). This is a small PR, with review and my signature.
   - zeoconnect-ui makes the application page intuitive, as item 0 of its plan. Each connection row shows its creation date, a short id, its status ("Needs attention" when it fails), and a plain sentence on what the application can do with it. The page states what is happening right now. The operator reviews the page before any further click is asked of him there.
2. **Newsletter copy comes first, as markdown in the org.** Before anything is generated in HubSpot, the FULL copy of the issue is filed as one markdown file in the org repository, at a link he can share externally:
   - subject, preheader, headline, every section, every link and source, and the image alt texts.
   - The writing must not be sloppy. profrod-ops' writing pass and dt-proofreader's reader pass run on that markdown first.
   - Only after he approves the copy is the HubSpot draft generated.
   - The current wording ("A green check is not a finished job" and so on) is rejected as sloppy and is rewritten.
3. **A proofreader UI in app.zeo.ac (urgent),** in the spirit of grammarly.com:
   - the copy shown with dt-proofreader's findings inline (each one suggested, accepted or rejected);
   - a shareable preview link others can open before the final render;
   - comments marked received, addressed or resolved.

   Owners: zeoapp (the app.zeo.ac UI) with dt-proofreader (findings format) and zeonewsroom (the copy source). A plan with times by 08:00 UTC; the first usable version by 18:00 UTC today.
