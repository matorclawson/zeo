#!/bin/sh
set -eu
cd /home/rodbot.guest/woodpecker-agent
test "$(grep -c '^WOODPECKER_AGENT_LABELS=' agent.env)" = 1
grep -qx 'WOODPECKER_AGENT_LABELS=platform=linux/arm64,pool=zeo-canary-20260914' agent.env
before=$(wc -l < agent.env)
umask 077
temporary=$(mktemp ./agent.env.filter.XXXXXX)
trap 'rm -f "$temporary"' EXIT
awk '$0 == "WOODPECKER_AGENT_LABELS=platform=linux/arm64,pool=zeo-canary-20260914" {$0="WOODPECKER_AGENT_LABELS=platform=linux/arm64,pool=zeo-canary-20260914,repo=rodriveracom/org-zeroemployeeorg"} {print}' agent.env > "$temporary"
test "$(wc -l < "$temporary")" = "$before"
mv "$temporary" agent.env
sudo systemctl restart zeo-woodpecker-agent.service
systemctl is-active zeo-woodpecker-agent.service
printf 'Exact repository filter installed; configuration line count preserved\n'
