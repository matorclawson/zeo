# Native harness architecture

```mermaid
flowchart TD
    App["ZeoApp terminal"] --> Host["Existing session transport"]
    Local["Local terminal"] --> Harness["Native Claude Code or Codex"]
    Host --> Harness
    Pomar["Optional Pomar hosting"] -. owns lifecycle .-> Harness
    Harness --> AX["Go architect AX tools"]
    AX <--> State["Durable context, memory and work"]
    AX --> Tools["Existing Go coordination and journal tools"]
```

| Layer | Owner | What this return does |
| --- | --- | --- |
| Web terminal and controls | ZeoApp | Reuses its boundary; adds no UI |
| PTY, retained seat, detach/reattach, fencing and VM lifecycle | Pomar or existing local host | Adds no transport or VM controller |
| Chat, reasoning, native transcript and tools | Claude Code or Codex | Uses the existing session; launches no nested model |
| Bootstrap, contracts, diagnostics and portable context | Go architect | Implements the AX commands |
| Memory, decisions, checkpoints and local work records | Go with existing SQLite driver | Durable, revision checked, explicitly retrievable |
| Agenda, Runtime, Messenger and signing authority | Their existing owners | Does not replace or grant their authority |

The original persistent identity, memory and work mechanisms survive. The
custom line-based chat front end and subprocess provider adapters are removed.
The standalone Python Sovereign Agent on PyPI remains a separate open-source
project; the architect has no dependency on it. Sovereign Agent/Hermes inspire
portable identity, selective memory and explicit continuity, not a copied UI.

## Supplied integration contracts inspected

ZeoApp `zeoapp-operator-workflows-20261031.zip` version 4:
`docs/pomar-web-terminal.md`, `app/TodosWeb/server/pomar-gateway.mjs` and its
terminal client contract. The web client already uses Pomar terminal V2,
explicit session/incarnation bindings, viewer/writer control and reconnect
without input replay. Closing the browser detaches rather than closing work.

Pomar `pomar-improved-source-and-review-20261031.zip` version 11:
`docs/seat-keepers.md`, `docs/harness-switching.md` and the retained-seat/session
contracts. Pomar owns persistent keeper state, fenced replacement and native
resume. Its private route is `/v1/environments/{environment}/agent/terminal`;
AX does not wrap, proxy or bypass it. A replacement harness still needs portable
architect context, which it obtains through AX bootstrap on the retained state.

These are source-contract observations, not claims of live installed versions.
No ZeoApp or Pomar deployment, authentication or remote integration was performed.

## Host provisioning

Install the reviewed Go executable on the existing seat's PATH. Retain the
standing native instructions and the seat's existing credentials/permissions.
Supply a stable conversation ID and a private durable state path. In Pomar,
that path must be on retained guest storage or an explicitly retained mount,
not disposable scratch. The host must verify retention; `--host pomar` does not
prove it. On a local seat, use the same Go tools and private state directly.

Start/resume/replace the native harness through the current host mechanism.
Tell the harness to run `zeoarchitect ax bootstrap --json`. It can then discover
and call every operation without new human prompts. AX never manages terminal
authority, guest credentials, provider account selection or scheduling.

## Validation and promotion

Local tests exercise fresh self-onboarding, idempotency, cross-runtime context
retrieval, revision conflicts, strict input, per-message acknowledgements and
absence of workspace writes or provider launches. These do not replace a native
agent acceptance run on the target host. Verify there that a fresh Claude and
Codex session each bootstraps, writes a checkpoint/work record and retrieves it
from the other session; ZeoApp disconnect preserves the owner session; and a
fenced Pomar replacement retains the same configured state volume. Then run the
normal independent review, macOS signing and release gates. Nothing here is a
signed release or a deployment.
