# Local notes helper lifecycle

The App runs its verified local notes model in one directly owned helper process.
This is process separation, **not an OS sandbox, XPC service, process-tree fence,
network/filesystem restriction or CPU/memory limit**. The authenticated bundle
helper is expected not to fork or leave descendants; this runner does not signal
process groups or enumerate other seats' processes.

The runner uses a private0700 scratch directory, null stdin, explicit executable
and arguments, and a small fixed environment (system PATH, C locale, owned TMPDIR).
It does not inherit shell credentials, DYLD injection or ambient configuration;
the bundle must resolve its libraries through its own rpaths. Actual model/helper
compatibility under this environment needs its separate optional inference gate.
No model download or successful generation is implied by the tiny-helper tests.

Nonblocking pipes retain at most8MiB per output stream and never spool helper
output to disk. A further byte refuses the result. A monotonic300-second default
wall deadline, cancellation or explicit stop begins TERM, then SIGKILL of only
the directly owned Process after0.5seconds. Observation of terminal exit is
bounded to another1second. A still-running child yields an explicit unconfirmed
termination error and retains custody/scratch; it does not fabricate reap or
cleanup or allow a replacement helper until terminal exit is observed. Ordinary
terminal outcomes remove only the owned scratch and clear the single-run slot.
These waits are operational limits, not guarantees against a stalled kernel or
host scheduling. No unlimited waitUntilExit or descendant-pipe EOF wait is used.

`make helper-boundary-test` exercises actual tiny nonforking child processes:
success, nonzero exit, signal exit, stdout/stderr overflow, deadline and Task or
explicit cancellation against a TERM-ignoring helper, overlap refusal, reaping,
private scratch cleanup, unrelated sentinel preservation and explicit later reuse.
It is included in `make verify`, runs only on ENG-UK-0006/zeobuild with the pinned
toolchain, and needs no window, model, signing credential, Runtime operation or
foreign process action. Corrupt-model-before-loader tests remain separate.
