#!/bin/sh
set -eu
test "$(hostname)" = colima-wp-linux-canary
test "$(id -u)" = 0
# The measured Colima DNS endpoint is on this guest's eth0, so its traffic
# traverses INPUT, not FORWARD. Permit only DNS to that exact address.
ip -4 address show eth0 | grep -F 'inet 192.168.5.3/24' >/dev/null
for bridge in docker0 br+; do
  for protocol in udp tcp; do
    iptables -C INPUT -i "$bridge" -d 192.168.5.3/32 -p "$protocol" --dport 53 -j ACCEPT 2>/dev/null || iptables -I INPUT 1 -i "$bridge" -d 192.168.5.3/32 -p "$protocol" --dport 53 -j ACCEPT
  done
done
