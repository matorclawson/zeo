# Prepared question: what would qualify the remaining close-failure condition?

sow: zeoapp#294. DESIGN PREPARATION ONLY. NOT SUBMITTED, NOT GRANTED,
NOT IMPLEMENTED. Real writer, Keychain, production composer and GUI remain OFF.

The source conditions before a real writer still include real Darwin close-failure
and actual App restart evidence. Current ClosedThenUnknownFence first closes its
real synthetic handle successfully, then throws a model error. This proves poison
and presentation propagation but is not an actual failing Darwin.close call.
A reconstructed coordinator also does not prove actual App/process restart.

One possible narrow next native test is controlled EBADF fault injection in a fresh,
bounded owned child process and private disposable fixture directory. After the
ordinary fence acquires its empty unique lock inode, the child would identify the
one descriptor for that newly-created inode in ITS OWN descriptor table using
fstat identity comparison. It would close only that descriptor while retaining the
handle, then immediately invoke the unchanged handle release. If the real Darwin
close returns EBADF, record that actual refusal and verify coordinator poison,
recovery cause and refusal before later item access. No descriptor would be exposed
by a new production API. No other process, seat, item, credential or real namespace
would be read or changed. This is not implemented or authorized yet.

Limits requiring an explicit owner decision:

- This deliberately violates the sealed handle's ownership invariant inside the
  disposable child. It is a fault case, not evidence of an ordinary production
  failure or a race that occurs in normal use.
- Closing behind a handle risks descriptor-number reuse by another thread. The
  fixture must not guess an FD, close a different object, assume EBADF occurred,
  retry an unknown close or silently turn a different outcome into success. Its
  isolation and exact-inode proof need review before anyone runs it.
- Even actual EBADF does not prove EINTR/unknown completion of a valid close.
  That distinction must remain explicit. No test is allowed to lower the existing
  unknown-completion recovery requirement or declare production durability.
- A second owned child can establish only process/fence lifecycle behavior.
  It cannot stand in for the actual App UI/action/quit/reopen receiving check.
- No Keychain, real writer, identity probe, signed App release, account change,
  service stop or GUI is part of this possible test.

The decision to route after106 qualification is whether this controlled native
fault-propagation experiment is useful and admissible at all, with its exact bounds,
or whether descriptor ownership must remain untouched and the close-failure
condition should wait for an owner-admitted alternative. Do not implement the
experiment merely because the proposal exists. A different design is preferable
to claiming that a model or injected errno proves a real close failure.

Current source106 changes only fixture API exclusion and related tests/docs; this
question does not broaden that grant. One coordinator per App process and actual
lifecycle/foreground/network binding remain before-composer requirements.
