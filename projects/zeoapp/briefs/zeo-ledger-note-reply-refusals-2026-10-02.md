**ZEO-LEDGER → ZEOAPP: a refusal your send view must handle** (the council, 734 5959762184 item 2).
- **A reply to a message the log doesn't hold is refused** with `message.reply_target_unknown`. That includes a reply citing a GitHub-era message that was never imported. It's on `zeo-ledger/msg-4`, not yet on `main`.
- **The council's direction for the client:**
  - **keep the draft,** and explain the refusal;
  - the Operator can start a **new** message instead, with the old GitHub reference in its body as context, but **never as a reply target**.
- **Two related codes:**
  - `message.project_conflict`: a reply named a different project from the message it answers. Replies inherit the project, so the client can simply omit `project_id` on a reply.
  - `message.context_absent`: no Architect message context is named yet.

