# Durable context without another chat UI

Use [native harness AX](agent-experience.md). The previous standalone `chat`
command, its Claude/Codex subprocess adapters and `session start --conversation`
option are removed. Existing `session start` still hands the terminal to the
native harness under the established release checks. ZeoApp/Pomar keep their
existing session and terminal mechanisms.

All prior conversation records remain readable in the same private SQLite
store. The additive migration adds idempotency constraints for new checkpoint
and acknowledgement entries. It does not delete history, memory, decisions or
work, and does not modify the authoritative review journal.

Historical import remains:

```sh
zeoarchitect conversation import-memory --id architect --directory /absolute/memory --json
zeoarchitect conversation records --id architect --kind memory --json
zeoarchitect conversation search --id architect --query signing --json
zeoarchitect conversation history --id architect --after 0 --limit 100 --json
```

Use the same `--state` for all commands when overriding the default. Markdown
imports are reference-only, source-hashed, bounded and idempotent. Changed source
files require reconciliation; they never silently replace active policy.

Migration from the prior return: stop its custom chat process and its provider
children through their existing owner, then use the native session and run AX
bootstrap on the same state directory. Do not run the old wrapper and a native
replacement concurrently. Legacy binding/turn fields remain for inspection and
compatibility; AX does not resume or replay an old wrapper turn. Inspect uncertain
external effects before retrying any action. Native checkpoints are explicit and
do not automatically capture previously unsaved native conversation text.

For backups, stop all state writers and copy the entire private state directory,
including any SQLite WAL files. Keep mode 0700 and do not traverse symlinks.
Existing redaction is a mitigation rather than an exhaustive secret detector.
No runtime credentials should be placed in memory or checkpoint text.
