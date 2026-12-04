---
name: QuackVideo creator flywheel
overview: "Rebuild QuackVideo as a production-grade, transcript-first content engine: one typed pipeline supports podcast, talking-head, tutorial, and short-form inputs, producing reviewable platform packages through a Typer CLI and shared Claude Code/Cursor skills. Consolidate the legacy FFmpeg code into one package, use ZeoCore for capability/result/artifact contracts, and stop before direct publishing."
todos:
  - id: govern-foundation
    content: Open governed ZEO work, replace packaging/tooling/config/license foundations, and establish a green `make verify` gate.
    status: completed
  - id: consolidate-media
    content: Consolidate legacy and quack-media code into one typed FFmpeg engine, artifact store, and tested low-level API; remove the orphan package.
    status: completed
  - id: build-domain-capabilities
    content: Implement Pydantic domain models and ZeoCore capabilities for ingest/QC, normalization, transcription, analysis, review, composition, packaging, and metrics import.
    status: completed
  - id: wire-workflows-cli
    content: Build resumable profile workflows and the Typer/Rich CLI with stable JSON output for all four content formats.
    status: completed
  - id: add-agent-surfaces
    content: Create shared Claude Code and Cursor skills that drive the CLI with explicit human approval gates.
    status: completed
  - id: prove-end-to-end
    content: Add synthetic and golden end-to-end tests for podcast, talking-head, tutorial, and social profiles; update docs and pass all verification gates.
    status: completed
isProject: false
---

# Rebuild QuackVideo as a creator flywheel

## Product boundary
- Treat this as a clean v1 behind the existing `quackvideo` name, not a compatibility repair. Preserve only proven concepts: episode workspaces, FFmpeg media operations, resumable artifacts, frame analysis, and synthetic fixtures.
- All four input profiles are first-class: `podcast`, `talking-head`, `tutorial`, and `social`. They share one pipeline and differ through typed profile policies rather than separate implementations.
- Produce reviewable packages only: polished master, podcast audio where applicable, timed transcript, chapters, ranked moments, approved clips, captions, thumbnail candidates, and platform metadata. No upload, scheduling, or direct publishing in this release.
- Use MIT consistently in [`LICENSE`](LICENSE), package metadata, and [`README.md`](README.md).

## Architecture
```mermaid
flowchart LR
 Source[SourceMedia] --> Ingest[IngestAndQC]
 Ingest --> Normalize[NormalizeMedia]
 Normalize --> Transcribe[TimedTranscript]
 Transcribe --> Analyze[ChaptersAndMoments]
 Analyze --> Review[HumanReviewManifest]
 Review --> Compose[ComposeApprovedAssets]
 Compose --> Packages[PlatformReadyPackages]
 Packages --> Metrics[PerformanceImport]
 Metrics --> Analyze

 CLI[TyperCLI] --> Runner[WorkflowRunner]
 Agent[ClaudeAndCursorSkills] --> CLI
 Runner --> Capabilities[ZeoCoreCapabilities]
 Capabilities --> Store[ArtifactStoreAndProvenance]
```
- Build domain contracts in [`src/quackvideo/domain/`](src/quackvideo/domain/) for projects, episodes, source assets, transcripts, moments, approvals, profiles, platform variants, manifests, and performance signals.
- Implement a deterministic, resumable artifact store in [`src/quackvideo/store/`](src/quackvideo/store/) with immutable source assets, content hashes, per-stage state, ZeoCore artifact references, run manifests, logs, and stable output paths.
- Replace the duplicated `ffmpeg-python` abstractions with a single safe FFmpeg/FFprobe command engine in [`src/quackvideo/media/`](src/quackvideo/media/). Port the useful probe/slice/streaming-detection behavior from [`quack-media/src/quack_media/video/`](quack-media/src/quack_media/video/) and then remove the orphaned nested package.
- Expose each reusable operation as a typed `BaseZeoTool` in [`src/quackvideo/capabilities/`](src/quackvideo/capabilities/), returning `CapabilityResult` and artifact manifests. Keep orchestration in [`src/quackvideo/workflows/`](src/quackvideo/workflows/) because ZeoCore is a kernel, not a runner.

## End-to-end capabilities
- Ingest and QC: probe streams, copy/hash immutable inputs, detect missing audio/video, silence, black frames, clipping, resolution/frame-rate issues, and emit an actionable QC report.
- Normalize: loudness normalization, audio extraction/replacement/mixing, safe video transcode, and canonical mezzanine generation.
- Transcribe: provider protocol plus local Whisper and ZeoCore-backed cloud adapters; emit word/segment JSON, SRT, VTT, and corrected Markdown while caching by source hash and provider settings.
- Analyze: combine transcript boundaries, silence, visual cuts, profile rules, and LLM analysis to produce chapters and explainable moment scores. Rank for hook strength, standalone clarity, novelty, density, and target-platform fit; retain a deterministic heuristic fallback.
- Review: materialize editable JSON/YAML review manifests and Typer commands to list, approve, reject, retime, and annotate candidates. Nothing is composed until explicitly approved.
- Compose: create profile-aware masters, podcast audio, landscape/square/vertical clips, subtitle tracks and optional burn-ins, safe-zone layouts, thumbnail contact sheets, and metadata drafts.
- Package: emit one self-contained directory per platform with media, captions, title/hook/description/hashtags, provenance, QC, and a machine-readable handoff manifest suitable for QuackDistro or another publisher.
- Learn: accept normalized CSV/JSON performance exports and attach outcomes to source moments so future ranking prompts and heuristics can use observed retention/engagement without implementing publishing integrations.

## CLI and agent surfaces
- Add [`src/quackvideo/cli.py`](src/quackvideo/cli.py) with Typer command groups: `doctor`, `project`, `ingest`, `run`, `transcribe`, `analyze`, `review`, `compose`, `package`, `metrics`, and low-level `media` commands. Every command supports human-readable Rich output and `--json` for agents.
- Make CLI, Python API, and ZeoCore tools consume the same Pydantic request models; agents should invoke the CLI rather than reimplement media logic.
- Add a canonical project skill and thin Claude Code/Cursor entrypoints under [`.claude/skills/quackvideo/`](.claude/skills/quackvideo/) and [`.cursor/skills/quackvideo/`](.cursor/skills/quackvideo/), documenting discovery, dry runs, approvals, resume behavior, artifact inspection, and failure recovery.

## Modern Python foundation
- Replace [`pyproject.toml`](pyproject.toml) with a lowercase package, Python 3.12+, Astral `uv`/`uv_build`, Typer, Pydantic v2/settings, Rich, ZeoCore, and lean optional extras for transcription/LLM providers. Remove Fire and unused speculative ML dependencies.
- Generate `uv.lock`; replace the corrupted [`.gitignore`](.gitignore); remove `requirements-dev.txt`; wire typed configuration from project `quackvideo.toml` plus environment variables.
- Rework [`Makefile`](Makefile) around `uv sync`, `format`, `lint`, `typecheck`, `test`, and mandatory `verify`; ensure cleanup never deletes user media. Add CI using the same `make verify` gate.
- Rewrite [`README.md`](README.md) to document only executable workflows, exact prerequisites, output layout, privacy/cost behavior, provider setup, and four complete profile examples.

## Verification and migration
- Replace stale tests with unit tests for every model/capability, mocked command/provider tests, Typer CLI tests, artifact/manifest contract tests, and failure/resume/idempotency coverage.
- Add FFmpeg integration tests built from retained synthetic generators, with one compact golden end-to-end fixture for each content profile and deterministic fake transcription/LLM providers for CI.
- Verify ZeoCore contract compliance, JSON agent output, safe path handling, no-shell command construction, interrupted-run recovery, and byte-identical cache reuse where inputs/config are unchanged.
- Start governed work through the associated ZEO corpus using its CLI rather than hand-authoring governance YAML; finish with `make verify`, profile smoke tests, and `zeo doctor`.