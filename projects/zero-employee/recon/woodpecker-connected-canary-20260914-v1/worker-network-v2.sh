#!/bin/sh
set -eu
test "$(hostname)" = colima-wp-linux-canary
test "$(id -u)" = 0
# Only the disposable CI guest is configured. Candidate containers cannot reach
# guest control ports or private networks; the agent's host-side gRPC is unaffected.
# Refuse repeat installation instead of temporarily emptying a live chain.
iptables -N ZEO_CI_EGRESS
iptables -A ZEO_CI_EGRESS -m conntrack --ctstate ESTABLISHED,RELATED -j RETURN
iptables -A ZEO_CI_EGRESS -d 192.168.5.3/32 -p udp --dport 53 -j RETURN
iptables -A ZEO_CI_EGRESS -d 192.168.5.3/32 -p tcp --dport 53 -j RETURN
for network in 0.0.0.0/8 10.0.0.0/8 100.64.0.0/10 127.0.0.0/8 169.254.0.0/16 172.16.0.0/12 192.168.0.0/16 224.0.0.0/4; do
  iptables -A ZEO_CI_EGRESS -d "$network" -j REJECT
done
iptables -A ZEO_CI_EGRESS -j RETURN
iptables -C DOCKER-USER -i docker0 -j ZEO_CI_EGRESS 2>/dev/null || iptables -I DOCKER-USER 1 -i docker0 -j ZEO_CI_EGRESS
iptables -C DOCKER-USER -i br+ -j ZEO_CI_EGRESS 2>/dev/null || iptables -I DOCKER-USER 1 -i br+ -j ZEO_CI_EGRESS
iptables -C INPUT -i docker0 -j REJECT 2>/dev/null || iptables -I INPUT 1 -i docker0 -j REJECT
iptables -C INPUT -i br+ -j REJECT 2>/dev/null || iptables -I INPUT 1 -i br+ -j REJECT
# Docker IPv6 is disabled; these rules also refuse a later bridge enabling it.
ip6tables -C FORWARD -i docker0 -j REJECT 2>/dev/null || ip6tables -I FORWARD 1 -i docker0 -j REJECT
ip6tables -C FORWARD -i br+ -j REJECT 2>/dev/null || ip6tables -I FORWARD 1 -i br+ -j REJECT
ip6tables -C INPUT -i docker0 -j REJECT 2>/dev/null || ip6tables -I INPUT 1 -i docker0 -j REJECT
ip6tables -C INPUT -i br+ -j REJECT 2>/dev/null || ip6tables -I INPUT 1 -i br+ -j REJECT
