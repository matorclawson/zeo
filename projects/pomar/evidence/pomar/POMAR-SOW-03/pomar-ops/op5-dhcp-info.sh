#!/bin/bash
set -u
TS=$(date -u +%Y%m%dT%H%M%SZ); LOG=/Users/Shared/zeo-prep/pomar-op5-dhcp-info-$TS.log
exec > >(tee -a "$LOG") 2>&1
IF=$(route -n get default 2>/dev/null | awk '/interface:/{print $2}')
GW=$(route -n get default 2>/dev/null | awk '/gateway:/{print $2}')
echo "interface: ${IF:-none}"
echo "MAC (hardware) address: $(ifconfig "${IF:-en0}" 2>/dev/null | awk '/ether/{print $2}')"
echo "current address: $(ipconfig getifaddr "${IF:-en0}" 2>/dev/null)"
echo "router admin page: http://${GW:-unknown}"
echo "DONE op5. Log: $LOG"
