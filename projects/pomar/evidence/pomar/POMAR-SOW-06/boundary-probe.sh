#!/bin/sh
# Read-only measurements for #744 items 5-8, run as the job in a Pomar guest.
# Nothing here changes the guest beyond one test file in /work and one in
# /pomar/outputs.
out=/pomar/outputs/probe.txt
{
echo "== identity"; id; echo "pwd=$(pwd)"
echo "== kernel"; uname -a
echo "== network interfaces"; ls /sys/class/net 2>&1
echo "== routes"; cat /proc/net/route 2>&1; cat /proc/net/ipv6_route 2>&1 | head -5
echo "== resolv.conf"; cat /etc/resolv.conf 2>&1
echo "== dns lookup of a public name"; getent hosts example.com; echo "getent_exit=$?"
echo "== tcp to a public address (1.1.1.1:443), 3 s"
timeout 3 bash -c 'exec 3<>/dev/tcp/1.1.1.1/443' 2>&1; echo "tcp_exit=$?"
echo "== host paths"; for p in /Users /home /root /Volumes /private; do ls -d "$p" 2>&1; done
echo "== environment (names only)"; env | sed 's/=.*//' | sort | tr '\n' ' '; echo
echo "== secrets-like names in the environment"; env | grep -iE 'token|secret|key|pass|auth' | sed 's/=.*/=<set>/' ; echo "(end)"
echo "== /work ownership and writability"; ls -ld /work; touch /work/.pomar-probe-write && echo "work_writable=yes" || echo "work_writable=no"; rm -f /work/.pomar-probe-write
echo "== mounts"; cat /proc/mounts
echo "== user namespaces"
cat /proc/sys/user/max_user_namespaces 2>&1
cat /proc/sys/kernel/unprivileged_userns_clone 2>&1
ls -l /proc/self/ns/ 2>&1
if [ -r /proc/config.gz ]; then zcat /proc/config.gz | grep -E 'CONFIG_USER_NS|CONFIG_PID_NS|CONFIG_NET_NS|CONFIG_SECCOMP|CONFIG_CGROUPS=' ; else echo "no /proc/config.gz"; fi
command -v unshare && { unshare --user --map-root-user true; echo "unshare_user_exit=$?"; unshare --user --map-root-user --pid --fork --mount-proc true; echo "unshare_user_pid_exit=$?"; unshare --user --map-root-user --net true; echo "unshare_user_net_exit=$?"; }
echo "== bubblewrap"; command -v bwrap || echo "no bwrap"
echo "== python and uv"; command -v python3 || echo "no python3"; command -v uv || echo "no uv"
echo "== caps"; grep -E '^Cap(Eff|Bnd)|NoNewPrivs|Seccomp' /proc/self/status
} > "$out" 2>&1
cat "$out"
