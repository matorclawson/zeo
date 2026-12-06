# Mental model and glossary

`zero-employee` is easier to use when you separate three things:

```text
chat      = temporary conversation
git       = code and durable files
zeo       = the records that explain what work exists and why
```

The goal is not to replace git or your issue tracker. The goal is to make agent
work recoverable: a new human or agent should be able to read the corpus and
understand the current state without reading a long chat transcript.

## The smallest useful model

```text
idea → intake → SOW → work → evidence → done
                  ↑
               ruling
```

- Capture an idea as an **intake**.
- Convert it into a **SOW** when the scope is clear.
- Ask for a **ruling** when there is a decision the worker should not guess.
- Use `zeo triage`, `zeo work`, and `zeo next` to navigate.

## Glossary

### Corpus

A git repository that stores ZEO records. `zeo init` creates one.

The marker file is:

```text
claude-md/CLAUDE.md
```

`zeo` finds a corpus by walking upward from your current directory until it finds
that marker.

### Intake

A lightweight file for a raw idea.

Use it when you can say the problem in plain English but do not yet know the
implementation details.

Example:

```bash
zeo intake "add a health-check endpoint"
```

### SOW

Statement of Work.

A SOW is the durable work record. It says what stream owns the work, what status
it is in, what “done” means, and what evidence should prove it.

You can create one directly:

```bash
zeo sow new demo health-check --title "Add health-check endpoint"
```

Most beginners should start with intake and promote later.

### Stream

A named line of work inside a project.

Example:

```text
project: demo
stream: health-check
```

The stream’s SOW files live under:

```text
projects/demo/sow/health-check/
```

### Ruling

A durable decision.

Use a ruling when a worker or agent hits a fork that should not be guessed:

- Which design should we choose?
- Is this scope allowed?
- Does this precedent apply?

Filing a ruling is not the same as delivering it. The asking SOW should cite it
back with `resolved_by`.

### Board

A generated local view of the corpus.

```bash
zeo board
```

It writes `STATE.md`, which is ignored by git. The board is useful for humans,
but the SOW/ruling files are the source of truth.

### Triage

The operator worklist.

```bash
zeo triage
```

It shows open questions, blocked work, handoffs, and resting streams.

### Seat

A role or identity in an agent organization.

Common seats:

- Master: integrates and sequences work.
- Sparring: reviews decisions and final PRs.
- Stream/worker: executes one scoped task.

You do not need seats for the first local tutorial.

### Session

A bounded period of Master-led work.

Session tooling tracks worker branches, rulings, readiness for review, and safe
closure. This is for teams running multiple agents, not for the first beginner
workflow.

### Relay

The local message ledger between registered seat instances.

Use it when you need Master, Sparring, and workers to communicate through durable
records rather than only chat.

### Worktree

A second checkout of the same git repository.

ZEO can create worktrees for seat instances so multiple agents can work without
editing the same files in the same directory.

## Which command should I run?

| Situation | Command |
| --- | --- |
| “I just installed this.” | `zeo --version`, then `zeo` |
| “I want to try it safely.” | `mkdir /tmp/zeo-demo && cd /tmp/zeo-demo && git init && git branch -m main && zeo init && git add .gitignore CLAUDE.md claude-md governance intake && git commit -m "initialize zeo corpus"` |
| “I have a raw idea.” | `zeo intake "..."` |
| “I want to see what is blocked.” | `zeo triage` |
| “I want one next action.” | `zeo next` |
| “I want to continue work.” | `zeo work` |
| “A ZEO file looks wrong.” | `zeo doctor FILE` |
| “I need all commands.” | `zeo help --all` |

## What to ignore at first

You can ignore these until the basic intake → SOW workflow makes sense:

- relay
- seats
- sessions
- worktrees
- branch garbage collection
- cost estimation
- MCP server
- Codex/Claude/Cursor/Gemini bridges

Those are useful later, but they are not required for the first successful use.
