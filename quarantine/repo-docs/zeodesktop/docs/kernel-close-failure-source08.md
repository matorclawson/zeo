# Deliberately invalidated descriptor: narrow close-branch evidence

sow: zeoapp#294. Operator continuation msg-architect-20261016T185002Z-b60a9c;
Council DESIGN AMEND zc-zeoapp294-closefail-c714-v1, conditions 1–11 accepted.
Source preparation only: native compile, fixture execution and full gate NOT_RUN.
Source review precedes any fixture execution. No production code changes.

The existing fence test executable now has a synchronous entry before any Task
or dispatch use. It posix_spawns three fresh child modes with an empty environment:
direct real release, coordinator/lifecycle chain, and deliberate descriptor reuse.
Each child validates ENG-UK/zeobuild and a private owned parent under the approved
TMPDIR, creates its own private directory, and has an alarm. The parent waits with
a deadline and checks both the child exit and its intended diagnostic. It never
invalidates a descriptor itself, and only stops its own timed-out child.
Before padding, only the fresh child raises its soft RLIMIT_NOFILE toward 4096,
bounded by its unchanged hard limit, reports before/after and requires at least
1024. Parent/service/global limits are unchanged. The parent resolves an absolute
child executable through _NSGetExecutablePath before spawning.

The test-only wrapper allocates 256 owned /dev/null descriptors before the real
fence acquire, identifies exactly one matching lock inode descriptor L, then
closes the padding. Before invalidation it again enumerates the descriptor table,
requires exactly the expected inode at L, counts at least 256 free lower slots,
checks the descriptor limit and rechecks inode identity. One synchronous frame
then closes L successfully, requires F_GETFD/EBADF and calls the unchanged real
release exactly once. No logging/await/fd allocation intervenes in the positive
path. A violated precondition traps without unwinding an invalidated handle.
The wrapper does not catch or map the error.

Stage 1 requires one thread before and after release, requires the actual
Failure.unavailable(.releaseUncertain), and fails loudly on normal return. Errno
after the catch is corroboration only: Handle does not preserve syscall errno.
Stage 2 uses a fresh child and the real coordinator, verifies the release error,
refusal of the next acquire, lifecycle unavailable/restart recovery and zero item
or client calls. Its thread counts are observations; placement is the precision
guard. No signed-approval action exists in this test and none is claimed tested.

The reuse control deliberately dup2s a known owned /dev/null object onto L AFTER
the EBADF precheck. Only this negative path violates the positive no-allocation
interval. Real release then returns normally; the child MUST fail at the named
reuse diagnostic, never count that as real close-failure evidence. External
qualification must also compile and run controls ignoring the real close result
(Stage 1 fails) and omitting coordinator cleanupUncertain (Stage 2 fails).

The helper exists only in OperatorTests, requires the existing dedicated fixture
condition at compile time and is included only by connect-file-fence-test. The
required fence API check scans ordinary Swift inputs/build recipe, tests an actual
helper-copy leakage control, and typechecks the real helper with complete context
but WITHOUT the dedicated condition, requiring its explicit compile-time refusal.
Existing fixture-API exclusion probes remain.
No new target, dependency, flag, production FD API or gate removal is introduced.

Precise label: real kernel EBADF from a deliberately invalidated descriptor;
programming-error class; the invalidating close already released the lock. Not
EIO, EINTR, unknown completion, App restart, signed-approval action evidence or
physical custody. The never-retry/unknown-completion recovery requirement remains.
Real key/Keychain, writer, namespace/composer, network, GUI, signing/install/release
and studio are untouched. The next real-approval step still needs the operator
key/trust/consumer contract and an admitted signed receiving workflow.
