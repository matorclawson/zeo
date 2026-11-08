# R4 name readiness and fresh-policy receiving

Created:2026-10-28. Status:PREPARED LINES, NOT EXECUTED. sow:Runtime715rev70 / Messenger28. Governing Architect050750 and042045:morning operator sitting, one merged-unit payload, R4 by07:00Z. No tonight freeze, service change or DNS action.

## Actual dependency state at receiving

Architect050750 signs PR123 at exacte13af205a038c0f747bf24ac1e6bb60549f2c1a0. Root official GitHub API read after that message still returned state=open, merged=false, merged_at=null. Its merge_commit_sha field is therefore NOT actual merge evidence and is not a source pin. Messenger owns merged-source payload rebuild and new policy/hash handback; Root does not launch a second gate/build. Full chain remains actual merge primary -> rebuilt merged payload -> approved Root placement -> observed new target policy -> coherent R4.

## C1: prove -02 answers the NAME before DNS point

After the approved new payload/policy receiving and actual morning activation, Runtime from the authorized Mac node sends its OWN zeo-rt identity to -02 with Host messenger.zeo.ac. A pinned-route name probe avoids the circular assumption that global DNS has already changed. It does not change DNS or prove any resolver has changed. Commands are single physical lines, no Cloudflare access:

`/usr/bin/curl -q --noproxy '*' --fail --silent --show-error --connect-timeout 5 --max-time 15 --resolve messenger.zeo.ac:7743:100.105.32.109 -H 'X-Zmail-Instance: zeo-rt' http://messenger.zeo.ac:7743/v1/health`

`/usr/bin/curl -q --noproxy '*' --fail --silent --show-error --connect-timeout 5 --max-time 15 --resolve messenger.zeo.ac:7743:100.105.32.109 -H 'X-Zmail-Instance: zeo-rt' http://messenger.zeo.ac:7743/v1/whoami`

Expected RESULT:actual successful health response naming the NEW observed merged build and actual whoami=zeo-rt, with the NAME Host header accepted. A curl0 or TCP connection alone is insufficient; preserve response/build/identity receipt. These are read-only requests and do not cross the first-mail-write boundary. If the name Host request is refused, operator DNS line does NOT run.

Only after that receipt may operator/ZEOconnect run the already approved DNS point line. Root performs NO Cloudflare CLI/API call, including readback. Operator/provider receipt is separate from service health.

After operator DNS readback, each actual Mac/ENG/iMac node checks its real name resolution and performs an unpinned name request before route switching:

`/usr/bin/curl -q --noproxy '*' --fail --silent --show-error --connect-timeout 5 --max-time 15 -H 'X-Zmail-Instance: zeo-rt' http://messenger.zeo.ac:7743/v1/health`

The shown identity is valid only on Root's own authorized Mac; each other node uses its OWN admitted seat for whoami. Do not copy zeo-rt to an unauthorized node. The health/build must match the new -02 receipt; stale DNS to the Mac is not PASS. iMac local resolver/client/hook state remains operator-observed, not inferred from another host or the earlier SSH refusal.

## Fresh target policy and acceptance

After approved Root places the NEW merged-source payload/policy, read raw /etc/zeo-cd/messenger-service-policy.json through the existing pinned Root SSH route. Record raw bytes/hash, source_commit and actual payload/unit/client/installer pins in a NEW immutable observation; preserve old a1e6/baf87 receipt as history. Re-read actual payload correspondence, service UID/GID/modes and installer state. A proposed policy or old receipt does not meet this.

Bind the refreshed snapshot in the acceptance generator and print its snapshot SHA plus actual raw-policy SHA beside decoded actual16-key JSON/operator line. Current acceptancev3 c84722ee is CouncilADEQUATE, but its prior observed file contents are not the new morning policy. Any new receipt locator/pin change gets an immutable successor and narrow diff, not silent overwrite.

Repin receiver/carrier expected source_commit, caller receiver hash, any changed loader/readback/publisher/acceptance tools and coherent name helper/plist/commands from ACTUAL new inputs. No unmerged source, oldbaf87 equivalence claim or implicit IP-approval transfer. Source preparation alone is not Host acceptance, DNS proof, activation, delivery or operator GO.

The existing source completion request msg-zeo-rt-rt_R4_name_payload_completion_event_20261028 remains the real handoff via incoming Messenger hooks. No duplicate gate, native subscription, timed wake, cutover job or automatic execution was registered.
