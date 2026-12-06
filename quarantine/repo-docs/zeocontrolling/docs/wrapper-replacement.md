# The interim run wrapper and the condition for replacing it

sow: zeocontrolling-SOW-01. `deploy/run-report.sh` (with `deploy/mirror-inputs.sh` and the plist) is an INTERIM wrapper. It is not a scheduling framework and must not grow into one.

- **Maintained owner:** Runtime. The maintained occurrence/result capability (UTC occurrence identity, durable claim before effects, same-occurrence UNKNOWN with no retry, protected result lookup, install/inspect/uninstall, mirror/snapshot refresh) belongs to zeo-rt-SOW-742 (receiving maintainer: Root, zeo-rt), designed in the shared 741/742 install layer.
- **Replacement condition:** when Runtime's maintained operation is installed AND qualified (reviewed, admitted, with a demonstrated unattended run), delete `deploy/run-report.sh` and the plist and have the maintained entry run `zeoctl report tracks --period last:24h --issue` directly. `deploy/mirror-inputs.sh` is replaced by Runtime's maintained snapshot refresh once an authenticated producer exists.
- **What goes upstream:** the occurrence-custody scenarios of `deploy/test-run-report.sh` (kill the wrapper with a live collector; recycled PID; concurrent starts; failed not retried; budget timeout) are contributed to Runtime as acceptance controls, and Controlling's two pure `internal/scheduledjob/controlling_spec` files follow the common contract once the issuer binds the paths. One implementation, not two.
- **Until then:** the wrapper is not installed anywhere by this seat.
