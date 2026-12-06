# Checkpoint deadlines and continuation context

Opted-in live bindings set `require_checkpoint_observation`. Their ACTIVE work
items carry the immutable owner-admitted checkpoint ID/attempt, material record
time/reference and original expected checkpoint time. Qualified host adapters
must authenticate that owner, resolve the current work/session and reject a
same-ID record whose bytes changed. These fields are a proposed typed adapter
input, not a claim that Messenger or a remote host exports it today.

Newly admitted work can have an original expected checkpoint without any
material checkpoint yet. Its material time/reference are both absent, and the
deadline remains eligible. Admission does not become fabricated progress.

The original expected checkpoint is the first deadline. The second is that
deadline plus the reviewed activity stale-minus-nudge interval. Observer polls,
tool chatter and turn starts cannot refresh either. Nudges still need a fresh
completed-turn boundary and existing cooldown/focus checks. A busy native goal
does not receive duplicate work nudges, while a due progress alert remains
independent even when goal metadata is missing, expired, unknown or stopped.
Progress alerts use the original checkpoint occurrence and deadline; ordinary
focus cannot erase a missed progress deadline. Complete, fresh ACTIVE work with
no checkpoint instead produces a named missing-checkpoint coverage alert after
the original task-age stale bound. That incident has its own dedupe key, does
not invent a progress deadline or material progress, and never nudges the actor.
Unavailable work coverage produces neither incident. Due mail remains separate.

The chart exposes `work_progress`, `work_deadline` and `work_checkpoint` apart
from last activity. Response proves response; it does not prove useful work.
Non-opted bindings preserve the prior attention occurrence digest and behavior.

`organization.ContinuationCapsuleFor` reads the existing strict work journal
and returns an immutable-content digest plus at most 8,192 JSON bytes. It keeps
original scope/non-goals, acceptance/mandates, dependencies/baselines and exact
session/attempt/binding, then the latest occupancy/next action/blocker/owner and
original checkpoint deadline. Oversized context refuses rather than truncating
stopping conditions. Large evidence is referenced, not loaded. Re-reading does
not make a new heartbeat, material checkpoint, authority grant or deadline.
Future checkpoints are limited to 24 hours after the retained occupancy record;
a later occupancy may preserve an already-overdue original checkpoint.

These primitives execute no model, queue, goal, restart or helper. An eventual
dispatcher must re-read current withdrawal, binding, ownership and native turn
state at its effect boundary, reserve before queueing and reconcile the original
uncertain occurrence. Paused/blocked/ended capsules cannot authorize continuation.
The current owner queue contract and authenticated two-host observation remain
separate prerequisites. Helper results and decision history still need their
admitted metadata adapter; this increment does not claim unlimited context or
automatic model compaction.
