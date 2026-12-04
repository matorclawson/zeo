# Proposed next source scope: explain and recover coordination failures

sow: zeoapp#294. Prepared while104's6cd verification runs. NOT SUBMITTED, NOT GRANTED, NOT IMPLEMENTED. Any implementation is conditional on104 acceptance and an explicit next source/test disposition. This note does not close the before-writer UI condition.

## Operator need and current source

An operator whose private coordination directory is unsafe currently receives only a generic unavailable result. An uncertain release poisons the coordinator, but the presentation does not tell the operator a restart is required. Retrying in that process cannot fix the poison. The next slice should make the specific refusal understandable and provide one honest action without repairing or deleting anything.

Current code: OperatorConnectFileFence.Failure.unavailable(path:) combines all causes; its recovery string says ask support. OperatorConnectVaultTransitions keeps cleanupUncertain private. OperatorConnectLifecycle reduces acquisition/release errors to unavailable. OperatorConnectSetupView displays a generic not-yet-available panel, and OperatorServiceStatus creates its setup model with no client/custody. That default must stay unavailable. The new lifecycle and bridge have no production composer.

## Proposed source shape

1. A finite, redacted coordination-recovery value distinguishes unsafe directory metadata, unsafe lock metadata, replaced lock name, ordinary contention, failed system inspection/open and uncertain release. Preserve the original refusal rather than inferring ownership from errno. Keep a bounded unknown-system-operation fallback. A local path is available explicitly for the view; descriptions, debug output, mirrors, errors and exports do not expose it.
2. Propagate the failure category through the coordinator and lifecycle as a separate recovery presentation value, preserving busy/unavailable and all cancellation/lease rules. An uncertain release remains poisoned. A Retry must not clear that state or call a new writer. No cause grants clear, pairing or a network operation.
3. Add a small native SwiftUI recovery component using the existing OperatorTypography and ordinary inline layout. A directory/lock problem shows its actual cause and a deliberate Reveal coordination folder action, routed through an injected harmless revealer in native tests. Busy offers explicit Retry after the holder finishes. Release uncertainty explains Quit and reopen before retry. No automatic Finder launch, repair, chmod, deletion, lock replacement, age/PID stealing, process kill or app relaunch.
4. Use the same component in the prepared connection settings surface and explicit Screens fixtures. Default settings still has no client/custody/composer and remains unavailable. A synthetic guide may be injected for source/model and attended screenshot review; it is visibly diagnostic and cannot enable account actions. New fixture states do not grant launch permission. Do not claim that an uncomposed component proves an actual production failure reaches the UI.
5. The fixture hook remains a separate before-composer obligation. Agree the one-argument production initializer/source check before changing it; do not silently add compilation flags. This scope does not create a live composer or one-to-one production namespace binding.

## Proposed user text and actions

| Verified cause | Explanation | One action |
| --- | --- | --- |
| Unsafe private directory metadata | ZeoApp cannot safely use this coordination folder; the named ownership, permissions or type check failed. | Reveal coordination folder |
| Unsafe lock metadata or replaced name | The connection lock failed the named safety check. ZeoApp will not replace or remove it. | Reveal coordination folder |
| Ordinary contention | Another App operation is using this connection. | Retry after it finishes |
| Unknown system failure | ZeoApp could not complete the named coordination check. The saved connection has not been declared cleared. | Retry; retain bounded unknown cause if it fails |
| Release outcome unknown / poisoned process | ZeoApp cannot verify that coordination ended. This process cannot retry safely. | Quit and reopen instruction; no in-process repair |

Text must come from the actual finite cause, not a generic ask-support string. Exact directory/lock details are local UI context, never a second secret journal. A folder reveal is not authorization to delete its contents. Real process restart behavior and correct action visibility remain receiving proof obligations.

## Proposed checks and unchanged holds

Native tests inject each actual failure stage, carry the cause to the view's model, verify explicit action dispatch with no implicit window, and prove a poisoned coordinator cannot retry while a newly constructed one can acquire after the old handle is known closed. Controls must detect erased cause, automatic reveal, in-process poison reset and loss of no-repair behavior. Source-static and the full unchanged native gate stay mandatory on ENG-UK/zeobuild with ordinary admission and two workers. Add required source/test inputs only; no removed gate or new tool/dependency.

A reconstructed-coordinator test is not an actual app/process restart. A source view is not an attended screenshot or operator acceptance. Both remain OPEN before a real writer, together with real Darwin close-failure evidence, signed-Mac C/D, every-v1-writer exclusion, exact roots/transport/App admission and current attendance. No actual Security operation, item/namespace creation, live codec/composer/Broker request, signing, entitlement/install/release/account/service or studio work.

App maintainer proposal only. Route the concrete scope to Architect after104's current result/source disposition; Council reviews changed design and exact source. Preserve this note as prepared planning, not approval or a new ACTIVE SOW.
