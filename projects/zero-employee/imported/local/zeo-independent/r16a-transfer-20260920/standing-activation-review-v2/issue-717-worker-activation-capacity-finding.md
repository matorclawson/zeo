# Issue717 worker activation and capacity finding

# Capacity failure: recovery inputs and boundaries

Port correction is applied as immutable policy org-runtime-worker-20260920-v2, SHA256 74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7. Original v1 remains intact. Original parked launchd label was unloaded after readback; new label org.zeroemployee.zeo.ci.worker.org.20260920.v2 is loaded but parked.

Worker reached ENABLED and provider assigned Runtime pipeline45/workflow115 to agent4. The clone succeeded; runtime-full-go-gate started. The continuous storage check subsequently refused capacity and fenced transport/agent, retaining the owner because guest execution was unresolved during cleanup. Current guest unit MainPID=0, no running containers; retained container71842be83155 exited137. Provider still reports pipeline45 running. No successful job or attestation is claimed. READINESS-07 did not pass and no readiness marker exists; controller activation refused before dispatch.

128GiB venue with96GiB reserve and20% floor leaves about6.2GiB for use. Current capacity margin is -331880039bytes. Parent reserve still has275167688294bytes margin. Merely retrying cannot work. Guest has a770518016byte transfer archive, but reclaiming that duplicate provides less than1GiB and does not establish enough headroom for the full gate. No files or claims were deleted.

Proposed recovery: increase the sparse venue to192GiB, retaining96GiB reserve and20% floor (approximately57.6GiB usable before filesystem overhead, around51GiB beyond current allocation). This exceeds the earlier explicit128GiB capacity decision and remains unapplied. Preserve current UUID where the storage tooling permits, otherwise follow configuration re-pin review; never assume identity preservation. Re-read actual parent capacity and image/device mapping before preparing exact resize operations.

Before any worker restart: reconcile pipeline45 through supported Woodpecker cancellation/terminal-state readback after proving guest execution ended; retain original logs and exit137. Use qualified zeo ci worker reconcile --runtime-root /Users/rodbot/.local/share/zeo/org-runtime-worker-20260920 --plan org-runtime-worker-20260920-v2 to release ownership only once BOTH admitted repository inventories and guest quiescence pass. Never remove owner manually. Confirm clock/custody/capacity and image/worker digests, then kickstart the existing v2 label. Read live readiness before controller activation.

Standing authority remains installed, expires2026-10-20T16:18:36Z. Bootstrap revocations still due before2026-10-03T00:00:00Z after standing attestation. No production revocation, GitHub mutation, ruleset act, or DuckTyper workload change performed.

## worker-port-correction-v1/live-dispatched/install.json

SHA256 `77ae15ca8ca448427d71bbcbeb03491a78c24f7a00a9d584d1162bda13c9dd97`

```text
1: {
2:   "exit_code": 1,
3:   "stdout": "",
4:   "stderr": "zeo: activation.artifact_conflict\n"
5: }
```

## worker-port-correction-v1/live-dispatched/launchd-before.txt

SHA256 `c3b142e80e41957f95d741c893691bb480a136ca374515af0b7c5610397c1a2b`

```text
1: gui/501/org.zeroemployee.zeo.ci.worker.org.20260920 = {
2: 	active count = 0
3: 	path = /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/worker.plist
4: 	type = LaunchAgent
5: 	state = not running
6: 
7: 	program = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
8: 	arguments = {
9: 		/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
10: 		ci
11: 		worker
12: 		serve
13: 		--runtime-root
14: 		/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920
15: 		--plan
16: 		org-runtime-worker-20260920-v1
17: 		--resting-exit
18: 	}
19: 
20: 	stdout path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stdout
21: 	stderr path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stderr
22: 	inherited environment = {
23: 		SSH_AUTH_SOCK => /var/run/com.apple.launchd.5C0gZxZZYQ/Listeners
24: 	}
25: 
26: 	default environment = {
27: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
28: 	}
29: 
30: 	environment = {
31: 		OSLogRateLimit => 64
32: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
33: 		LC_ALL => C
34: 		HOME => /Users/rodbot
35: 		XPC_SERVICE_NAME => org.zeroemployee.zeo.ci.worker.org.20260920
36: 	}
37: 
38: 	domain = gui/501 [100037]
39: 	asid = 100037
40: 	minimum runtime = 10
41: 	exit timeout = 40
42: 	runs = 2
43: 	last exit code = 0
44: 
45: 	semaphores = {
46: 		successful exit => 0
47: 	}
48: 
49: 	resource coalition = {
50: 		ID = 275577
51: 		type = resource
52: 		state = active
53: 		active count = 1
54: 		name = org.zeroemployee.zeo.ci.worker.org.20260920
55: 	}
56: 
57: 	jetsam coalition = {
58: 		ID = 275578
59: 		type = jetsam
60: 		state = active
61: 		active count = 1
62: 		name = org.zeroemployee.zeo.ci.worker.org.20260920
63: 	}
64: 
65: 	spawn type = background (5)
66: 	jetsam priority = 40
67: 	jetsam memory limit (active) = (unlimited)
68: 	jetsam memory limit (inactive) = (unlimited)
69: 	jetsamproperties category = daemon
70: 	jetsam thread limit = 32
71: 	cpumon = default
72: 
73: 	properties = runatload | low priority i/o | inferred program
74: }
```

## worker-port-correction-v1/live-dispatched/original-policy.json

SHA256 `4e56ab5f54aa6a8b9ec376afcfc829cab8b3de58adec32384942949391e0c5a8`

```text
1: {"schema":"zeo.worker-admission-policy/v2","id":"org-runtime-worker-20260920-v1","repository":"","repository_id":0,"agent_id":4,"url":"https://mac-mini.tail29b7b0.ts.net:8443","token_file":"/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token","storage":{"colima_home":"/Volumes/ZeoOrg20260920/runtime-ci/colima","mount_point":"/Volumes/ZeoOrg20260920","volume_uuid":"283DC34E-1271-47EF-A696-21AB1555BE35","reserved_bytes":103079215104,"parent_mount_point":"/Volumes/AIPEMedia1","parent_volume_uuid":"8A5FA18C-96EE-3D0E-85CB-26CEF0389E85","parent_reserved_bytes":171798691840},"ssh":{"path":"/usr/bin/ssh","sha256":"17542914a3fb55e7efeb35a90d594a21c84bf6a4cfe1fc8ddff5606dc2658fc3"},"ssh_config":{"path":"/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/wp-linux-org.conf","sha256":"2667d8df29073de09538aed0c4f89ca5688e068dacb0cce2044db4e4bce58ef9"},"known_hosts":{"path":"/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/known_hosts","sha256":"f0c84d31755e3f352e633d5dd1633cf0a1c4d9131e70083e4fe7735afc692c2c"},"control_ssh_config":{"path":"/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-policy-v1/wp-control.conf","sha256":"f7c8b7189dfc1d793d83cea250d8941dbe8983368af9de25b26c95ca2e86c9c6"},"control_ssh_host":"lima-colima-wp-control","worker_port_file":"/Volumes/ZeoOrg20260920/runtime-ci/colima/_lima/colima-wp-linux-org/ssh.config","control_port_file":"/Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config","control_port_source_root":"/Volumes/ZeoCI20260914/runtime-ci/colima","socket_directory":"/Users/rodbot/.local/share/zeo/org-wps","ssh_host":"lima-colima-wp-linux-org","guest_root":"/home/rodbot.guest/org-worker-20260920","agent_sha256":"0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831","environment_sha256":"b1a5f4bcd537002ba38de862bfce11e6d690ddf7379e33da31d76aaaf8186718","service_sha256":"7d6cf4d1c08b4db89ebc131f2c6e0288b9dad1060f4a612de6c70a7bf41b6db4","firewall_sha256":"778e14356e86b58aa97f8d7d9decf8e39e1d0e321217bd4c2a0d5f03d123a7f0","firewall":[{"family":"iptables","chain":"ZEO_CI_EGRESS","rules":[["-m","conntrack","--ctstate","RELATED,ESTABLISHED","-j","RETURN"],["-d","192.168.5.3/32","-p","udp","-m","udp","--dport","53","-j","RETURN"],["-d","192.168.5.3/32","-p","tcp","-m","tcp","--dport","53","-j","RETURN"],["-d","0.0.0.0/8","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","10.0.0.0/8","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","100.64.0.0/10","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","127.0.0.0/8","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","169.254.0.0/16","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","172.16.0.0/12","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","192.168.0.0/16","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","224.0.0.0/4","-j","REJECT","--reject-with","icmp-port-unreachable"],["-j","RETURN"]]},{"family":"iptables","chain":"DOCKER-USER","rules":[["-i","br+","-j","ZEO_CI_EGRESS"],["-i","docker0","-j","ZEO_CI_EGRESS"]]},{"family":"iptables","chain":"INPUT","rules":[["-d","192.168.5.3/32","-i","br+","-p","tcp","-m","tcp","--dport","53","-j","ACCEPT"],["-d","192.168.5.3/32","-i","br+","-p","udp","-m","udp","--dport","53","-j","ACCEPT"],["-d","192.168.5.3/32","-i","docker0","-p","tcp","-m","tcp","--dport","53","-j","ACCEPT"],["-d","192.168.5.3/32","-i","docker0","-p","udp","-m","udp","--dport","53","-j","ACCEPT"],["-i","br+","-j","REJECT","--reject-with","icmp-port-unreachable"],["-i","docker0","-j","REJECT","--reject-with","icmp-port-unreachable"]]},{"family":"ip6tables","chain":"INPUT","rules":[["-i","br+","-j","REJECT","--reject-with","icmp6-port-unreachable"],["-i","docker0","-j","REJECT","--reject-with","icmp6-port-unreachable"]]},{"family":"ip6tables","chain":"FORWARD","rules":[["-i","br+","-j","REJECT","--reject-with","icmp6-port-unreachable"],["-i","docker0","-j","REJECT","--reject-with","icmp6-port-unreachable"]]}],"labels":"platform=linux/arm64,!pool=zeo-org-20260920,repo=*","memory_bytes":1610612736,"cpu_quota":150000,"proxy_port":49102,"control_port":49103,"control_remote_port":49000,"worker_port":49101,"repositories":[{"repository":"rodriveracom/org-zeroemployeeorg","repository_id":3},{"repository":"rodriveracom/zero-employee","repository_id":2}]}
```

## worker-port-correction-v1/live-dispatched/provider-before.json

SHA256 `e8264704a9f4816db074a97760093bf86d830d7c3fb9ac7ec719ec301550998c`

```text
1: {
2:   "observed_at": "2026-09-20T16:33:01.376169+00:00",
3:   "agent": {
4:     "id": 4,
5:     "name": "",
6:     "paused": null,
7:     "last_contact": 0,
8:     "platform": "",
9:     "backend": "",
10:     "capacity": 0,
11:     "version": "",
12:     "custom_labels": null,
13:     "no_schedule": true,
14:     "owner_id": 1
15:   },
16:   "pipelines": [
17:     {
18:       "id": 383,
19:       "number": 47,
20:       "status": "pending",
21:       "event": "push",
22:       "commit": "6f26535b63460b25665f5b4ea17f1dcd72e05b35",
23:       "created": 1789913813,
24:       "started": 0,
25:       "finished": 0
26:     },
27:     {
28:       "id": 370,
29:       "number": 45,
30:       "status": "pending",
31:       "event": "pull_request",
32:       "commit": "3ce22ae73ad5207f599b7a7284351188c9877416",
33:       "created": 1789908846,
34:       "started": 0,
35:       "finished": 0
36:     },
37:     {
38:       "id": 354,
39:       "number": 43,
40:       "status": "canceled",
41:       "event": "pull_request",
42:       "commit": "da801d1116b5d978dd66c15383ceda0bf6362443",
43:       "created": 1789872556,
44:       "started": 0,
45:       "finished": 1789908848
46:     },
47:     {
48:       "id": 343,
49:       "number": 42,
50:       "status": "pending",
51:       "event": "pull_request",
52:       "commit": "d5b9285caadd490269af2c8bd6b7fbbbfee8d72b",
53:       "created": 1789868330,
54:       "started": 0,
55:       "finished": 0
56:     },
57:     {
58:       "id": 337,
59:       "number": 40,
60:       "status": "canceled",
61:       "event": "push",
62:       "commit": "aa59e0440963e09e66784baf53d285c1fe13b36d",
63:       "created": 1789867188,
64:       "started": 0,
65:       "finished": 1789913815
66:     },
67:     {
68:       "id": 335,
69:       "number": 39,
70:       "status": "pending",
71:       "event": "pull_request",
72:       "commit": "f8569db91b5a4549426119846e43c754b4f79751",
73:       "created": 1789866559,
74:       "started": 0,
75:       "finished": 0
76:     },
77:     {
78:       "id": 325,
79:       "number": 38,
80:       "status": "canceled",
81:       "event": "push",
82:       "commit": "71f15edf5d4bff7bf37e71aac8bba7a7efa303d2",
83:       "created": 1789860032,
84:       "started": 0,
85:       "finished": 1789867189
86:     },
87:     {
88:       "id": 323,
89:       "number": 37,
90:       "status": "pending",
91:       "event": "pull_request",
92:       "commit": "67d049f93aeea0e6f1f74d29abe33e485e178747",
93:       "created": 1789858337,
94:       "started": 0,
95:       "finished": 0
96:     },
97:     {
98:       "id": 320,
99:       "number": 35,
100:       "status": "canceled",
101:       "event": "push",
102:       "commit": "3fde6b61d73b03b54840eadab07d7a5a37452e41",
103:       "created": 1789857989,
104:       "started": 0,
105:       "finished": 1789860034
106:     },
107:     {
108:       "id": 309,
109:       "number": 34,
110:       "status": "canceled",
111:       "event": "pull_request",
112:       "commit": "8f0e4beb656bc38fdb62172b2d9bcb25137917d2",
113:       "created": 1789849603,
114:       "started": 0,
115:       "finished": 1789858339
116:     },
117:     {
118:       "id": 305,
119:       "number": 33,
120:       "status": "pending",
121:       "event": "pull_request",
122:       "commit": "c76c985e483d308640ab33f8b1dc93968e2aded0",
123:       "created": 1789848253,
124:       "started": 0,
125:       "finished": 0
126:     },
127:     {
128:       "id": 298,
129:       "number": 31,
130:       "status": "canceled",
131:       "event": "push",
132:       "commit": "b696be62a61561ee78a5d6e13ffbc6478fc7a31d",
133:       "created": 1789837914,
134:       "started": 0,
135:       "finished": 1789857990
136:     },
137:     {
138:       "id": 296,
139:       "number": 30,
140:       "status": "pending",
141:       "event": "pull_request",
142:       "commit": "5929a466139177408d1718cd0175ff8320290699",
143:       "created": 1789837689,
144:       "started": 0,
145:       "finished": 0
146:     },
147:     {
148:       "id": 256,
149:       "number": 29,
150:       "status": "canceled",
151:       "event": "pull_request",
152:       "commit": "f7d3a476dd5cd22cb7e46acdafed75464b1f0b4b",
153:       "created": 1789783125,
154:       "started": 0,
155:       "finished": 1789868332
156:     },
157:     {
158:       "id": 253,
159:       "number": 28,
160:       "status": "canceled",
161:       "event": "pull_request",
162:       "commit": "c2cfbfd129a3d59ff8ac8b015b14d1f19ea507fd",
163:       "created": 1789782642,
164:       "started": 0,
165:       "finished": 1789848255
166:     },
167:     {
168:       "id": 247,
169:       "number": 27,
170:       "status": "canceled",
171:       "event": "pull_request",
172:       "commit": "997047cf901da898ceccc1a478e9542a553f2f69",
173:       "created": 1789780405,
174:       "started": 0,
175:       "finished": 1789783126
176:     },
177:     {
178:       "id": 242,
179:       "number": 26,
180:       "status": "canceled",
181:       "event": "pull_request",
182:       "commit": "23c5c2e49dc2698d37a8e240ae6cf02707da093d",
183:       "created": 1789779048,
184:       "started": 0,
185:       "finished": 1789780407
186:     },
187:     {
188:       "id": 241,
189:       "number": 25,
190:       "status": "canceled",
191:       "event": "pull_request",
192:       "commit": "b5ceb9ae21ca984cdd14b6f2d3336db476cce388",
193:       "created": 1789778663,
194:       "started": 0,
195:       "finished": 1789779050
196:     },
197:     {
198:       "id": 170,
199:       "number": 24,
200:       "status": "pending",
201:       "event": "pull_request",
202:       "commit": "8305fd3cd3a5dfa47e7385b75e4c9531bc43f132",
203:       "created": 1789549529,
204:       "started": 0,
205:       "finished": 0
206:     },
207:     {
208:       "id": 168,
209:       "number": 23,
210:       "status": "canceled",
211:       "event": "pull_request",
212:       "commit": "aa7c028690a56e54838ccdb46c65424f6d371458",
213:       "created": 1789524292,
214:       "started": 0,
215:       "finished": 1789549531
216:     },
217:     {
218:       "id": 166,
219:       "number": 22,
220:       "status": "canceled",
221:       "event": "push",
222:       "commit": "df65a6c714497e45f1b7b7ed8f25824173de0caa",
223:       "created": 1789523802,
224:       "started": 0,
225:       "finished": 1789837916
226:     },
227:     {
228:       "id": 164,
229:       "number": 21,
230:       "status": "pending",
231:       "event": "pull_request",
232:       "commit": "37b08d196854e115df864690c56141cfa83ee695",
233:       "created": 1789523733,
234:       "started": 0,
235:       "finished": 0
236:     },
237:     {
238:       "id": 161,
239:       "number": 20,
240:       "status": "canceled",
241:       "event": "push",
242:       "commit": "b16135b35c7b667d8ab77ef5e3f2fc9693d1d148",
243:       "created": 1789521614,
244:       "started": 0,
245:       "finished": 1789523803
246:     },
247:     {
248:       "id": 160,
249:       "number": 19,
250:       "status": "pending",
251:       "event": "pull_request",
252:       "commit": "313ce860ee7af995c5571d91dbd0ba68f89db9f2",
253:       "created": 1789520886,
254:       "started": 0,
255:       "finished": 0
256:     },
257:     {
258:       "id": 156,
259:       "number": 18,
260:       "status": "pending",
261:       "event": "pull_request",
262:       "commit": "3dc26342612bc92d614b0280571d2d573ab053c0",
263:       "created": 1789504252,
264:       "started": 0,
265:       "finished": 0
266:     },
267:     {
268:       "id": 153,
269:       "number": 17,
270:       "status": "pending",
271:       "event": "pull_request",
272:       "commit": "52f7d2601ef49dbbb80245812fbe58055892508c",
273:       "created": 1789503776,
274:       "started": 0,
275:       "finished": 0
276:     },
277:     {
278:       "id": 151,
279:       "number": 16,
280:       "status": "canceled",
281:       "event": "push",
282:       "commit": "20a700143d41f3f24a98302a71dd783aa04948d5",
283:       "created": 1789500486,
284:       "started": 0,
285:       "finished": 1789521616
286:     },
287:     {
288:       "id": 149,
289:       "number": 15,
290:       "status": "pending",
291:       "event": "pull_request",
292:       "commit": "1d27a904e29607d274f7db4ece9505ee361738e1",
293:       "created": 1789497266,
294:       "started": 0,
295:       "finished": 0
296:     },
297:     {
298:       "id": 146,
299:       "number": 14,
300:       "status": "canceled",
301:       "event": "pull_request",
302:       "commit": "3821f79fe6c79f4b6d85a9d3b40e411b12b1f7e4",
303:       "created": 1789489806,
304:       "started": 0,
305:       "finished": 1789497268
306:     },
307:     {
308:       "id": 143,
309:       "number": 13,
310:       "status": "canceled",
311:       "event": "push",
312:       "commit": "6d4e9c053bd430f0725bbfab8d2fe773f306b23c",
313:       "created": 1789484353,
314:       "started": 0,
315:       "finished": 1789500487
316:     },
317:     {
318:       "id": 140,
319:       "number": 12,
320:       "status": "pending",
321:       "event": "pull_request",
322:       "commit": "dae4a6dc518a35fb21e09f251923ae83054db611",
323:       "created": 1789483215,
324:       "started": 0,
325:       "finished": 0
326:     },
327:     {
328:       "id": 137,
329:       "number": 11,
330:       "status": "canceled",
331:       "event": "push",
332:       "commit": "23f608f071ecc2d76c52e730a91afb99232d1b59",
333:       "created": 1789482061,
334:       "started": 0,
335:       "finished": 1789484355
336:     },
337:     {
338:       "id": 134,
339:       "number": 10,
340:       "status": "pending",
341:       "event": "pull_request",
342:       "commit": "60e10dc8acaa096086dbc8210a53922fe555826c",
343:       "created": 1789481836,
344:       "started": 0,
345:       "finished": 0
346:     },
347:     {
348:       "id": 133,
349:       "number": 9,
350:       "status": "canceled",
351:       "event": "push",
352:       "commit": "0b3d64ff31fd61c6abf04150114c12c8f270441b",
353:       "created": 1789481421,
354:       "started": 0,
355:       "finished": 1789482063
356:     },
357:     {
358:       "id": 131,
359:       "number": 8,
360:       "status": "pending",
361:       "event": "pull_request",
362:       "commit": "b669ecefdfc19066f764acaa3eb0fb24d08456a9",
363:       "created": 1789481188,
364:       "started": 0,
365:       "finished": 0
366:     },
367:     {
368:       "id": 128,
369:       "number": 7,
370:       "status": "canceled",
371:       "event": "push",
372:       "commit": "a0b4f9741587fde1db9a40d7bb13966406952a52",
373:       "created": 1789480382,
374:       "started": 0,
375:       "finished": 1789481423
376:     },
377:     {
378:       "id": 114,
379:       "number": 5,
380:       "status": "canceled",
381:       "event": "pull_request",
382:       "commit": "fc7674464271bf336b9e6a3a6bd31b3dc7016f3d",
383:       "created": 1789436913,
384:       "started": 0,
385:       "finished": 1789483217
386:     },
387:     {
388:       "id": 111,
389:       "number": 4,
390:       "status": "canceled",
391:       "event": "pull_request",
392:       "commit": "e1b65659e0e656f641736188e7cfa5c40ae4b8e5",
393:       "created": 1789435480,
394:       "started": 0,
395:       "finished": 1789436914
396:     },
397:     {
398:       "id": 106,
399:       "number": 3,
400:       "status": "canceled",
401:       "event": "pull_request",
402:       "commit": "e47098c30d6ae7b3b9ba4b301203bcd2989f4fa5",
403:       "created": 1789432944,
404:       "started": 0,
405:       "finished": 1789435481
406:     },
407:     {
408:       "id": 101,
409:       "number": 2,
410:       "status": "canceled",
411:       "event": "pull_request",
412:       "commit": "f5bcc247afae03103eaf53c63976dc9177da13b3",
413:       "created": 1789428583,
414:       "started": 0,
415:       "finished": 1789432945
416:     },
417:     {
418:       "id": 98,
419:       "number": 1,
420:       "status": "canceled",
421:       "event": "pull_request",
422:       "commit": "060cd80010031abec82396d89043c48fe32768f7",
423:       "created": 1789426747,
424:       "started": 0,
425:       "finished": 1789428585
426:     }
427:   ]
428: }
```

## worker-port-correction-v1/immutable-policy-reconciliation/install.json

SHA256 `c1e67a994b733b539e8df129e572275ac6686ad6c51ae52bf068ead00e9c0797`

```text
1: {
2:   "exit_code": 0,
3:   "stdout": "{\"id\":\"org-runtime-worker-20260920-v2\",\"policy_digest\":\"74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7\",\"state\":\"CONFIGURED\"}\n",
4:   "stderr": ""
5: }
```

## worker-port-correction-v1/immutable-policy-reconciliation/installed-policy.json

SHA256 `74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7`

```text
1: {"schema":"zeo.worker-admission-policy/v2","id":"org-runtime-worker-20260920-v2","repository":"","repository_id":0,"agent_id":4,"url":"https://mac-mini.tail29b7b0.ts.net:8443","token_file":"/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token","storage":{"colima_home":"/Volumes/ZeoOrg20260920/runtime-ci/colima","mount_point":"/Volumes/ZeoOrg20260920","volume_uuid":"283DC34E-1271-47EF-A696-21AB1555BE35","reserved_bytes":103079215104,"parent_mount_point":"/Volumes/AIPEMedia1","parent_volume_uuid":"8A5FA18C-96EE-3D0E-85CB-26CEF0389E85","parent_reserved_bytes":171798691840},"ssh":{"path":"/usr/bin/ssh","sha256":"17542914a3fb55e7efeb35a90d594a21c84bf6a4cfe1fc8ddff5606dc2658fc3"},"ssh_config":{"path":"/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/wp-linux-org.conf","sha256":"2667d8df29073de09538aed0c4f89ca5688e068dacb0cce2044db4e4bce58ef9"},"known_hosts":{"path":"/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/known_hosts","sha256":"f0c84d31755e3f352e633d5dd1633cf0a1c4d9131e70083e4fe7735afc692c2c"},"control_ssh_config":{"path":"/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-policy-v1/wp-control.conf","sha256":"f7c8b7189dfc1d793d83cea250d8941dbe8983368af9de25b26c95ca2e86c9c6"},"control_ssh_host":"lima-colima-wp-control","worker_port_file":"/Volumes/ZeoOrg20260920/runtime-ci/colima/_lima/colima-wp-linux-org/ssh.config","control_port_file":"/Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config","control_port_source_root":"/Volumes/ZeoCI20260914/runtime-ci/colima","socket_directory":"/Users/rodbot/.local/share/zeo/org-wps","ssh_host":"lima-colima-wp-linux-org","guest_root":"/home/rodbot.guest/org-worker-20260920","agent_sha256":"0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831","environment_sha256":"b1a5f4bcd537002ba38de862bfce11e6d690ddf7379e33da31d76aaaf8186718","service_sha256":"7d6cf4d1c08b4db89ebc131f2c6e0288b9dad1060f4a612de6c70a7bf41b6db4","firewall_sha256":"778e14356e86b58aa97f8d7d9decf8e39e1d0e321217bd4c2a0d5f03d123a7f0","firewall":[{"family":"iptables","chain":"ZEO_CI_EGRESS","rules":[["-m","conntrack","--ctstate","RELATED,ESTABLISHED","-j","RETURN"],["-d","192.168.5.3/32","-p","udp","-m","udp","--dport","53","-j","RETURN"],["-d","192.168.5.3/32","-p","tcp","-m","tcp","--dport","53","-j","RETURN"],["-d","0.0.0.0/8","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","10.0.0.0/8","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","100.64.0.0/10","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","127.0.0.0/8","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","169.254.0.0/16","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","172.16.0.0/12","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","192.168.0.0/16","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","224.0.0.0/4","-j","REJECT","--reject-with","icmp-port-unreachable"],["-j","RETURN"]]},{"family":"iptables","chain":"DOCKER-USER","rules":[["-i","br+","-j","ZEO_CI_EGRESS"],["-i","docker0","-j","ZEO_CI_EGRESS"]]},{"family":"iptables","chain":"INPUT","rules":[["-d","192.168.5.3/32","-i","br+","-p","tcp","-m","tcp","--dport","53","-j","ACCEPT"],["-d","192.168.5.3/32","-i","br+","-p","udp","-m","udp","--dport","53","-j","ACCEPT"],["-d","192.168.5.3/32","-i","docker0","-p","tcp","-m","tcp","--dport","53","-j","ACCEPT"],["-d","192.168.5.3/32","-i","docker0","-p","udp","-m","udp","--dport","53","-j","ACCEPT"],["-i","br+","-j","REJECT","--reject-with","icmp-port-unreachable"],["-i","docker0","-j","REJECT","--reject-with","icmp-port-unreachable"]]},{"family":"ip6tables","chain":"INPUT","rules":[["-i","br+","-j","REJECT","--reject-with","icmp6-port-unreachable"],["-i","docker0","-j","REJECT","--reject-with","icmp6-port-unreachable"]]},{"family":"ip6tables","chain":"FORWARD","rules":[["-i","br+","-j","REJECT","--reject-with","icmp6-port-unreachable"],["-i","docker0","-j","REJECT","--reject-with","icmp6-port-unreachable"]]}],"labels":"platform=linux/arm64,!pool=zeo-org-20260920,repo=*","memory_bytes":1610612736,"cpu_quota":150000,"proxy_port":49202,"control_port":49203,"control_remote_port":49000,"worker_port":49101,"repositories":[{"repository":"rodriveracom/org-zeroemployeeorg","repository_id":3},{"repository":"rodriveracom/zero-employee","repository_id":2}]}
```

## worker-port-correction-v1/immutable-policy-reconciliation/new-label-bootstrap.json

SHA256 `cbf7d5bdaa935ea8317e011a950c330a9c7b8cde84911df400376137cb2a992d`

```text
1: {"exit_code": 0, "stdout": "", "stderr": ""}
```

## worker-port-correction-v1/immutable-policy-reconciliation/old-label-before.txt

SHA256 `c3b142e80e41957f95d741c893691bb480a136ca374515af0b7c5610397c1a2b`

```text
1: gui/501/org.zeroemployee.zeo.ci.worker.org.20260920 = {
2: 	active count = 0
3: 	path = /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/worker.plist
4: 	type = LaunchAgent
5: 	state = not running
6: 
7: 	program = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
8: 	arguments = {
9: 		/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
10: 		ci
11: 		worker
12: 		serve
13: 		--runtime-root
14: 		/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920
15: 		--plan
16: 		org-runtime-worker-20260920-v1
17: 		--resting-exit
18: 	}
19: 
20: 	stdout path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stdout
21: 	stderr path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stderr
22: 	inherited environment = {
23: 		SSH_AUTH_SOCK => /var/run/com.apple.launchd.5C0gZxZZYQ/Listeners
24: 	}
25: 
26: 	default environment = {
27: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
28: 	}
29: 
30: 	environment = {
31: 		OSLogRateLimit => 64
32: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
33: 		LC_ALL => C
34: 		HOME => /Users/rodbot
35: 		XPC_SERVICE_NAME => org.zeroemployee.zeo.ci.worker.org.20260920
36: 	}
37: 
38: 	domain = gui/501 [100037]
39: 	asid = 100037
40: 	minimum runtime = 10
41: 	exit timeout = 40
42: 	runs = 2
43: 	last exit code = 0
44: 
45: 	semaphores = {
46: 		successful exit => 0
47: 	}
48: 
49: 	resource coalition = {
50: 		ID = 275577
51: 		type = resource
52: 		state = active
53: 		active count = 1
54: 		name = org.zeroemployee.zeo.ci.worker.org.20260920
55: 	}
56: 
57: 	jetsam coalition = {
58: 		ID = 275578
59: 		type = jetsam
60: 		state = active
61: 		active count = 1
62: 		name = org.zeroemployee.zeo.ci.worker.org.20260920
63: 	}
64: 
65: 	spawn type = background (5)
66: 	jetsam priority = 40
67: 	jetsam memory limit (active) = (unlimited)
68: 	jetsam memory limit (inactive) = (unlimited)
69: 	jetsamproperties category = daemon
70: 	jetsam thread limit = 32
71: 	cpumon = default
72: 
73: 	properties = runatload | low priority i/o | inferred program
74: }
```

## worker-port-correction-v1/immutable-policy-reconciliation/old-label-bootout.json

SHA256 `cbf7d5bdaa935ea8317e011a950c330a9c7b8cde84911df400376137cb2a992d`

```text
1: {"exit_code": 0, "stdout": "", "stderr": ""}
```

## worker-port-correction-v1/immutable-policy-reconciliation/provider-enabled.json

SHA256 `7d25cf11821f20ec1be1e9c78b7a7030a6feaf755120105ef4ade82758e267a2`

```text
1: {
2:   "observed_at": "2026-09-20T16:34:25.816429+00:00",
3:   "agent": {
4:     "id": 4,
5:     "name": "",
6:     "paused": null,
7:     "last_contact": 1789922064,
8:     "platform": "linux/arm64",
9:     "backend": "docker",
10:     "capacity": 1,
11:     "version": "3.18.1",
12:     "custom_labels": {
13:       "!pool": "zeo-org-20260920",
14:       "platform": "linux/arm64",
15:       "repo": "*"
16:     },
17:     "no_schedule": false,
18:     "owner_id": 1
19:   },
20:   "pipelines": [
21:     {
22:       "id": 383,
23:       "number": 47,
24:       "status": "pending",
25:       "event": "push",
26:       "commit": "6f26535b63460b25665f5b4ea17f1dcd72e05b35",
27:       "created": 1789913813,
28:       "started": 0,
29:       "finished": 0
30:     },
31:     {
32:       "id": 370,
33:       "number": 45,
34:       "status": "running",
35:       "event": "pull_request",
36:       "commit": "3ce22ae73ad5207f599b7a7284351188c9877416",
37:       "created": 1789908846,
38:       "started": 1789922046,
39:       "finished": 0
40:     },
41:     {
42:       "id": 354,
43:       "number": 43,
44:       "status": "canceled",
45:       "event": "pull_request",
46:       "commit": "da801d1116b5d978dd66c15383ceda0bf6362443",
47:       "created": 1789872556,
48:       "started": 0,
49:       "finished": 1789908848
50:     },
51:     {
52:       "id": 343,
53:       "number": 42,
54:       "status": "pending",
55:       "event": "pull_request",
56:       "commit": "d5b9285caadd490269af2c8bd6b7fbbbfee8d72b",
57:       "created": 1789868330,
58:       "started": 0,
59:       "finished": 0
60:     },
61:     {
62:       "id": 337,
63:       "number": 40,
64:       "status": "canceled",
65:       "event": "push",
66:       "commit": "aa59e0440963e09e66784baf53d285c1fe13b36d",
67:       "created": 1789867188,
68:       "started": 0,
69:       "finished": 1789913815
70:     },
71:     {
72:       "id": 335,
73:       "number": 39,
74:       "status": "pending",
75:       "event": "pull_request",
76:       "commit": "f8569db91b5a4549426119846e43c754b4f79751",
77:       "created": 1789866559,
78:       "started": 0,
79:       "finished": 0
80:     },
81:     {
82:       "id": 325,
83:       "number": 38,
84:       "status": "canceled",
85:       "event": "push",
86:       "commit": "71f15edf5d4bff7bf37e71aac8bba7a7efa303d2",
87:       "created": 1789860032,
88:       "started": 0,
89:       "finished": 1789867189
90:     },
91:     {
92:       "id": 323,
93:       "number": 37,
94:       "status": "pending",
95:       "event": "pull_request",
96:       "commit": "67d049f93aeea0e6f1f74d29abe33e485e178747",
97:       "created": 1789858337,
98:       "started": 0,
99:       "finished": 0
100:     },
101:     {
102:       "id": 320,
103:       "number": 35,
104:       "status": "canceled",
105:       "event": "push",
106:       "commit": "3fde6b61d73b03b54840eadab07d7a5a37452e41",
107:       "created": 1789857989,
108:       "started": 0,
109:       "finished": 1789860034
110:     },
111:     {
112:       "id": 309,
113:       "number": 34,
114:       "status": "canceled",
115:       "event": "pull_request",
116:       "commit": "8f0e4beb656bc38fdb62172b2d9bcb25137917d2",
117:       "created": 1789849603,
118:       "started": 0,
119:       "finished": 1789858339
120:     },
121:     {
122:       "id": 305,
123:       "number": 33,
124:       "status": "pending",
125:       "event": "pull_request",
126:       "commit": "c76c985e483d308640ab33f8b1dc93968e2aded0",
127:       "created": 1789848253,
128:       "started": 0,
129:       "finished": 0
130:     },
131:     {
132:       "id": 298,
133:       "number": 31,
134:       "status": "canceled",
135:       "event": "push",
136:       "commit": "b696be62a61561ee78a5d6e13ffbc6478fc7a31d",
137:       "created": 1789837914,
138:       "started": 0,
139:       "finished": 1789857990
140:     },
141:     {
142:       "id": 296,
143:       "number": 30,
144:       "status": "pending",
145:       "event": "pull_request",
146:       "commit": "5929a466139177408d1718cd0175ff8320290699",
147:       "created": 1789837689,
148:       "started": 0,
149:       "finished": 0
150:     },
151:     {
152:       "id": 256,
153:       "number": 29,
154:       "status": "canceled",
155:       "event": "pull_request",
156:       "commit": "f7d3a476dd5cd22cb7e46acdafed75464b1f0b4b",
157:       "created": 1789783125,
158:       "started": 0,
159:       "finished": 1789868332
160:     },
161:     {
162:       "id": 253,
163:       "number": 28,
164:       "status": "canceled",
165:       "event": "pull_request",
166:       "commit": "c2cfbfd129a3d59ff8ac8b015b14d1f19ea507fd",
167:       "created": 1789782642,
168:       "started": 0,
169:       "finished": 1789848255
170:     },
171:     {
172:       "id": 247,
173:       "number": 27,
174:       "status": "canceled",
175:       "event": "pull_request",
176:       "commit": "997047cf901da898ceccc1a478e9542a553f2f69",
177:       "created": 1789780405,
178:       "started": 0,
179:       "finished": 1789783126
180:     },
181:     {
182:       "id": 242,
183:       "number": 26,
184:       "status": "canceled",
185:       "event": "pull_request",
186:       "commit": "23c5c2e49dc2698d37a8e240ae6cf02707da093d",
187:       "created": 1789779048,
188:       "started": 0,
189:       "finished": 1789780407
190:     },
191:     {
192:       "id": 241,
193:       "number": 25,
194:       "status": "canceled",
195:       "event": "pull_request",
196:       "commit": "b5ceb9ae21ca984cdd14b6f2d3336db476cce388",
197:       "created": 1789778663,
198:       "started": 0,
199:       "finished": 1789779050
200:     },
201:     {
202:       "id": 170,
203:       "number": 24,
204:       "status": "pending",
205:       "event": "pull_request",
206:       "commit": "8305fd3cd3a5dfa47e7385b75e4c9531bc43f132",
207:       "created": 1789549529,
208:       "started": 0,
209:       "finished": 0
210:     },
211:     {
212:       "id": 168,
213:       "number": 23,
214:       "status": "canceled",
215:       "event": "pull_request",
216:       "commit": "aa7c028690a56e54838ccdb46c65424f6d371458",
217:       "created": 1789524292,
218:       "started": 0,
219:       "finished": 1789549531
220:     },
221:     {
222:       "id": 166,
223:       "number": 22,
224:       "status": "canceled",
225:       "event": "push",
226:       "commit": "df65a6c714497e45f1b7b7ed8f25824173de0caa",
227:       "created": 1789523802,
228:       "started": 0,
229:       "finished": 1789837916
230:     },
231:     {
232:       "id": 164,
233:       "number": 21,
234:       "status": "pending",
235:       "event": "pull_request",
236:       "commit": "37b08d196854e115df864690c56141cfa83ee695",
237:       "created": 1789523733,
238:       "started": 0,
239:       "finished": 0
240:     },
241:     {
242:       "id": 161,
243:       "number": 20,
244:       "status": "canceled",
245:       "event": "push",
246:       "commit": "b16135b35c7b667d8ab77ef5e3f2fc9693d1d148",
247:       "created": 1789521614,
248:       "started": 0,
249:       "finished": 1789523803
250:     },
251:     {
252:       "id": 160,
253:       "number": 19,
254:       "status": "pending",
255:       "event": "pull_request",
256:       "commit": "313ce860ee7af995c5571d91dbd0ba68f89db9f2",
257:       "created": 1789520886,
258:       "started": 0,
259:       "finished": 0
260:     },
261:     {
262:       "id": 156,
263:       "number": 18,
264:       "status": "pending",
265:       "event": "pull_request",
266:       "commit": "3dc26342612bc92d614b0280571d2d573ab053c0",
267:       "created": 1789504252,
268:       "started": 0,
269:       "finished": 0
270:     },
271:     {
272:       "id": 153,
273:       "number": 17,
274:       "status": "pending",
275:       "event": "pull_request",
276:       "commit": "52f7d2601ef49dbbb80245812fbe58055892508c",
277:       "created": 1789503776,
278:       "started": 0,
279:       "finished": 0
280:     },
281:     {
282:       "id": 151,
283:       "number": 16,
284:       "status": "canceled",
285:       "event": "push",
286:       "commit": "20a700143d41f3f24a98302a71dd783aa04948d5",
287:       "created": 1789500486,
288:       "started": 0,
289:       "finished": 1789521616
290:     },
291:     {
292:       "id": 149,
293:       "number": 15,
294:       "status": "pending",
295:       "event": "pull_request",
296:       "commit": "1d27a904e29607d274f7db4ece9505ee361738e1",
297:       "created": 1789497266,
298:       "started": 0,
299:       "finished": 0
300:     },
301:     {
302:       "id": 146,
303:       "number": 14,
304:       "status": "canceled",
305:       "event": "pull_request",
306:       "commit": "3821f79fe6c79f4b6d85a9d3b40e411b12b1f7e4",
307:       "created": 1789489806,
308:       "started": 0,
309:       "finished": 1789497268
310:     },
311:     {
312:       "id": 143,
313:       "number": 13,
314:       "status": "canceled",
315:       "event": "push",
316:       "commit": "6d4e9c053bd430f0725bbfab8d2fe773f306b23c",
317:       "created": 1789484353,
318:       "started": 0,
319:       "finished": 1789500487
320:     },
321:     {
322:       "id": 140,
323:       "number": 12,
324:       "status": "pending",
325:       "event": "pull_request",
326:       "commit": "dae4a6dc518a35fb21e09f251923ae83054db611",
327:       "created": 1789483215,
328:       "started": 0,
329:       "finished": 0
330:     },
331:     {
332:       "id": 137,
333:       "number": 11,
334:       "status": "canceled",
335:       "event": "push",
336:       "commit": "23f608f071ecc2d76c52e730a91afb99232d1b59",
337:       "created": 1789482061,
338:       "started": 0,
339:       "finished": 1789484355
340:     },
341:     {
342:       "id": 134,
343:       "number": 10,
344:       "status": "pending",
345:       "event": "pull_request",
346:       "commit": "60e10dc8acaa096086dbc8210a53922fe555826c",
347:       "created": 1789481836,
348:       "started": 0,
349:       "finished": 0
350:     },
351:     {
352:       "id": 133,
353:       "number": 9,
354:       "status": "canceled",
355:       "event": "push",
356:       "commit": "0b3d64ff31fd61c6abf04150114c12c8f270441b",
357:       "created": 1789481421,
358:       "started": 0,
359:       "finished": 1789482063
360:     },
361:     {
362:       "id": 131,
363:       "number": 8,
364:       "status": "pending",
365:       "event": "pull_request",
366:       "commit": "b669ecefdfc19066f764acaa3eb0fb24d08456a9",
367:       "created": 1789481188,
368:       "started": 0,
369:       "finished": 0
370:     },
371:     {
372:       "id": 128,
373:       "number": 7,
374:       "status": "canceled",
375:       "event": "push",
376:       "commit": "a0b4f9741587fde1db9a40d7bb13966406952a52",
377:       "created": 1789480382,
378:       "started": 0,
379:       "finished": 1789481423
380:     },
381:     {
382:       "id": 114,
383:       "number": 5,
384:       "status": "canceled",
385:       "event": "pull_request",
386:       "commit": "fc7674464271bf336b9e6a3a6bd31b3dc7016f3d",
387:       "created": 1789436913,
388:       "started": 0,
389:       "finished": 1789483217
390:     },
391:     {
392:       "id": 111,
393:       "number": 4,
394:       "status": "canceled",
395:       "event": "pull_request",
396:       "commit": "e1b65659e0e656f641736188e7cfa5c40ae4b8e5",
397:       "created": 1789435480,
398:       "started": 0,
399:       "finished": 1789436914
400:     },
401:     {
402:       "id": 106,
403:       "number": 3,
404:       "status": "canceled",
405:       "event": "pull_request",
406:       "commit": "e47098c30d6ae7b3b9ba4b301203bcd2989f4fa5",
407:       "created": 1789432944,
408:       "started": 0,
409:       "finished": 1789435481
410:     },
411:     {
412:       "id": 101,
413:       "number": 2,
414:       "status": "canceled",
415:       "event": "pull_request",
416:       "commit": "f5bcc247afae03103eaf53c63976dc9177da13b3",
417:       "created": 1789428583,
418:       "started": 0,
419:       "finished": 1789432945
420:     },
421:     {
422:       "id": 98,
423:       "number": 1,
424:       "status": "canceled",
425:       "event": "pull_request",
426:       "commit": "060cd80010031abec82396d89043c48fe32768f7",
427:       "created": 1789426747,
428:       "started": 0,
429:       "finished": 1789428585
430:     }
431:   ]
432: }
```

## worker-port-correction-v1/immutable-policy-reconciliation/worker-policy.json

SHA256 `b92860eec9622a2a5096abde78abafeb58801d92a10ebbac8cdc37c749e040b8`

```text
1: {
2:   "schema": "zeo.worker-admission-policy/v2",
3:   "id": "org-runtime-worker-20260920-v2",
4:   "repository": "",
5:   "repository_id": 0,
6:   "agent_id": 4,
7:   "url": "https://mac-mini.tail29b7b0.ts.net:8443",
8:   "token_file": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token",
9:   "storage": {
10:     "colima_home": "/Volumes/ZeoOrg20260920/runtime-ci/colima",
11:     "mount_point": "/Volumes/ZeoOrg20260920",
12:     "volume_uuid": "283DC34E-1271-47EF-A696-21AB1555BE35",
13:     "reserved_bytes": 103079215104,
14:     "parent_mount_point": "/Volumes/AIPEMedia1",
15:     "parent_volume_uuid": "8A5FA18C-96EE-3D0E-85CB-26CEF0389E85",
16:     "parent_reserved_bytes": 171798691840
17:   },
18:   "ssh": {
19:     "path": "/usr/bin/ssh",
20:     "sha256": "17542914a3fb55e7efeb35a90d594a21c84bf6a4cfe1fc8ddff5606dc2658fc3"
21:   },
22:   "ssh_config": {
23:     "path": "/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/wp-linux-org.conf",
24:     "sha256": "2667d8df29073de09538aed0c4f89ca5688e068dacb0cce2044db4e4bce58ef9"
25:   },
26:   "known_hosts": {
27:     "path": "/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/known_hosts",
28:     "sha256": "f0c84d31755e3f352e633d5dd1633cf0a1c4d9131e70083e4fe7735afc692c2c"
29:   },
30:   "control_ssh_config": {
31:     "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-policy-v1/wp-control.conf",
32:     "sha256": "f7c8b7189dfc1d793d83cea250d8941dbe8983368af9de25b26c95ca2e86c9c6"
33:   },
34:   "control_ssh_host": "lima-colima-wp-control",
35:   "worker_port_file": "/Volumes/ZeoOrg20260920/runtime-ci/colima/_lima/colima-wp-linux-org/ssh.config",
36:   "control_port_file": "/Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config",
37:   "socket_directory": "/Users/rodbot/.local/share/zeo/org-wps",
38:   "ssh_host": "lima-colima-wp-linux-org",
39:   "guest_root": "/home/rodbot.guest/org-worker-20260920",
40:   "agent_sha256": "0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831",
41:   "environment_sha256": "b1a5f4bcd537002ba38de862bfce11e6d690ddf7379e33da31d76aaaf8186718",
42:   "service_sha256": "7d6cf4d1c08b4db89ebc131f2c6e0288b9dad1060f4a612de6c70a7bf41b6db4",
43:   "firewall_sha256": "778e14356e86b58aa97f8d7d9decf8e39e1d0e321217bd4c2a0d5f03d123a7f0",
44:   "firewall": [
45:     {
46:       "family": "iptables",
47:       "chain": "ZEO_CI_EGRESS",
48:       "rules": [
49:         [
50:           "-m",
51:           "conntrack",
52:           "--ctstate",
53:           "RELATED,ESTABLISHED",
54:           "-j",
55:           "RETURN"
56:         ],
57:         [
58:           "-d",
59:           "192.168.5.3/32",
60:           "-p",
61:           "udp",
62:           "-m",
63:           "udp",
64:           "--dport",
65:           "53",
66:           "-j",
67:           "RETURN"
68:         ],
69:         [
70:           "-d",
71:           "192.168.5.3/32",
72:           "-p",
73:           "tcp",
74:           "-m",
75:           "tcp",
76:           "--dport",
77:           "53",
78:           "-j",
79:           "RETURN"
80:         ],
81:         [
82:           "-d",
83:           "0.0.0.0/8",
84:           "-j",
85:           "REJECT",
86:           "--reject-with",
87:           "icmp-port-unreachable"
88:         ],
89:         [
90:           "-d",
91:           "10.0.0.0/8",
92:           "-j",
93:           "REJECT",
94:           "--reject-with",
95:           "icmp-port-unreachable"
96:         ],
97:         [
98:           "-d",
99:           "100.64.0.0/10",
100:           "-j",
101:           "REJECT",
102:           "--reject-with",
103:           "icmp-port-unreachable"
104:         ],
105:         [
106:           "-d",
107:           "127.0.0.0/8",
108:           "-j",
109:           "REJECT",
110:           "--reject-with",
111:           "icmp-port-unreachable"
112:         ],
113:         [
114:           "-d",
115:           "169.254.0.0/16",
116:           "-j",
117:           "REJECT",
118:           "--reject-with",
119:           "icmp-port-unreachable"
120:         ],
121:         [
122:           "-d",
123:           "172.16.0.0/12",
124:           "-j",
125:           "REJECT",
126:           "--reject-with",
127:           "icmp-port-unreachable"
128:         ],
129:         [
130:           "-d",
131:           "192.168.0.0/16",
132:           "-j",
133:           "REJECT",
134:           "--reject-with",
135:           "icmp-port-unreachable"
136:         ],
137:         [
138:           "-d",
139:           "224.0.0.0/4",
140:           "-j",
141:           "REJECT",
142:           "--reject-with",
143:           "icmp-port-unreachable"
144:         ],
145:         [
146:           "-j",
147:           "RETURN"
148:         ]
149:       ]
150:     },
151:     {
152:       "family": "iptables",
153:       "chain": "DOCKER-USER",
154:       "rules": [
155:         [
156:           "-i",
157:           "br+",
158:           "-j",
159:           "ZEO_CI_EGRESS"
160:         ],
161:         [
162:           "-i",
163:           "docker0",
164:           "-j",
165:           "ZEO_CI_EGRESS"
166:         ]
167:       ]
168:     },
169:     {
170:       "family": "iptables",
171:       "chain": "INPUT",
172:       "rules": [
173:         [
174:           "-d",
175:           "192.168.5.3/32",
176:           "-i",
177:           "br+",
178:           "-p",
179:           "tcp",
180:           "-m",
181:           "tcp",
182:           "--dport",
183:           "53",
184:           "-j",
185:           "ACCEPT"
186:         ],
187:         [
188:           "-d",
189:           "192.168.5.3/32",
190:           "-i",
191:           "br+",
192:           "-p",
193:           "udp",
194:           "-m",
195:           "udp",
196:           "--dport",
197:           "53",
198:           "-j",
199:           "ACCEPT"
200:         ],
201:         [
202:           "-d",
203:           "192.168.5.3/32",
204:           "-i",
205:           "docker0",
206:           "-p",
207:           "tcp",
208:           "-m",
209:           "tcp",
210:           "--dport",
211:           "53",
212:           "-j",
213:           "ACCEPT"
214:         ],
215:         [
216:           "-d",
217:           "192.168.5.3/32",
218:           "-i",
219:           "docker0",
220:           "-p",
221:           "udp",
222:           "-m",
223:           "udp",
224:           "--dport",
225:           "53",
226:           "-j",
227:           "ACCEPT"
228:         ],
229:         [
230:           "-i",
231:           "br+",
232:           "-j",
233:           "REJECT",
234:           "--reject-with",
235:           "icmp-port-unreachable"
236:         ],
237:         [
238:           "-i",
239:           "docker0",
240:           "-j",
241:           "REJECT",
242:           "--reject-with",
243:           "icmp-port-unreachable"
244:         ]
245:       ]
246:     },
247:     {
248:       "family": "ip6tables",
249:       "chain": "INPUT",
250:       "rules": [
251:         [
252:           "-i",
253:           "br+",
254:           "-j",
255:           "REJECT",
256:           "--reject-with",
257:           "icmp6-port-unreachable"
258:         ],
259:         [
260:           "-i",
261:           "docker0",
262:           "-j",
263:           "REJECT",
264:           "--reject-with",
265:           "icmp6-port-unreachable"
266:         ]
267:       ]
268:     },
269:     {
270:       "family": "ip6tables",
271:       "chain": "FORWARD",
272:       "rules": [
273:         [
274:           "-i",
275:           "br+",
276:           "-j",
277:           "REJECT",
278:           "--reject-with",
279:           "icmp6-port-unreachable"
280:         ],
281:         [
282:           "-i",
283:           "docker0",
284:           "-j",
285:           "REJECT",
286:           "--reject-with",
287:           "icmp6-port-unreachable"
288:         ]
289:       ]
290:     }
291:   ],
292:   "labels": "platform=linux/arm64,!pool=zeo-org-20260920,repo=*",
293:   "memory_bytes": 1610612736,
294:   "cpu_quota": 150000,
295:   "proxy_port": 49202,
296:   "control_port": 49203,
297:   "control_remote_port": 49000,
298:   "worker_port": 49101,
299:   "repositories": [
300:     {
301:       "repository": "rodriveracom/org-zeroemployeeorg",
302:       "repository_id": 3
303:     },
304:     {
305:       "repository": "rodriveracom/zero-employee",
306:       "repository_id": 2
307:     }
308:   ],
309:   "control_port_source_root": "/Volumes/ZeoCI20260914/runtime-ci/colima"
310: }
```

## worker-port-correction-v1/immutable-policy-reconciliation/worker-v2.plist

SHA256 `ac3672e4cc5650d76ed27b65becba55b10f00a1629bfe0b19ee4e747985c2217`

```text
1: <?xml version="1.0" encoding="UTF-8"?>
2: <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
3: <plist version="1.0">
4: <dict>
5: 	<key>EnvironmentVariables</key>
6: 	<dict>
7: 		<key>HOME</key>
8: 		<string>/Users/rodbot</string>
9: 		<key>LC_ALL</key>
10: 		<string>C</string>
11: 		<key>PATH</key>
12: 		<string>/usr/bin:/bin:/usr/sbin:/sbin</string>
13: 	</dict>
14: 	<key>ExitTimeOut</key>
15: 	<integer>40</integer>
16: 	<key>KeepAlive</key>
17: 	<dict>
18: 		<key>SuccessfulExit</key>
19: 		<false/>
20: 	</dict>
21: 	<key>Label</key>
22: 	<string>org.zeroemployee.zeo.ci.worker.org.20260920.v2</string>
23: 	<key>LowPriorityIO</key>
24: 	<true/>
25: 	<key>ProcessType</key>
26: 	<string>Background</string>
27: 	<key>ProgramArguments</key>
28: 	<array>
29: 		<string>/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64</string>
30: 		<string>ci</string>
31: 		<string>worker</string>
32: 		<string>serve</string>
33: 		<string>--runtime-root</string>
34: 		<string>/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920</string>
35: 		<string>--plan</string>
36: 		<string>org-runtime-worker-20260920-v2</string>
37: 		<string>--resting-exit</string>
38: 	</array>
39: 	<key>RunAtLoad</key>
40: 	<true/>
41: 	<key>StandardErrorPath</key>
42: 	<string>/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stderr</string>
43: 	<key>StandardOutPath</key>
44: 	<string>/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stdout</string>
45: 	<key>ThrottleInterval</key>
46: 	<integer>10</integer>
47: </dict>
48: </plist>
```

## readiness-07-evidence/agent.json

SHA256 `884f8fc3e91d7f4b13964457a64a5c423e1522fb82f4c67fced6f6c69ca0e42e`

```text
1: {
2:   "id": 4,
3:   "last_contact": 1789922094,
4:   "platform": "linux/arm64",
5:   "backend": "docker",
6:   "capacity": 1,
7:   "version": "3.18.1",
8:   "custom_labels": {
9:     "!pool": "zeo-org-20260920",
10:     "platform": "linux/arm64",
11:     "repo": "*"
12:   },
13:   "no_schedule": true
14: }
```

## readiness-07-evidence/pipeline45.json

SHA256 `dc8403358700da00f57273468f09a43fca2d398850029988834c61978a970e75`

```text
1: {
2:   "id": 370,
3:   "number": 45,
4:   "author": "matorclawson",
5:   "parent": 0,
6:   "event": "pull_request",
7:   "event_reason": [
8:     ""
9:   ],
10:   "status": "running",
11:   "errors": null,
12:   "created": 1789908846,
13:   "updated": 1789922046,
14:   "started": 1789922046,
15:   "finished": 0,
16:   "deploy_to": "",
17:   "deploy_task": "",
18:   "commit": "3ce22ae73ad5207f599b7a7284351188c9877416",
19:   "branch": "main",
20:   "rerun_count": 0,
21:   "ref": "refs/pull/137/merge",
22:   "refspec": "principal/org-pool-r9-20260920:main",
23:   "author_avatar": "https://avatars.githubusercontent.com/u/261499607?v=4",
24:   "forge_url": "https://github.com/rodriveracom/zero-employee/pull/137",
25:   "reviewed_by": "",
26:   "reviewed": 0,
27:   "workflows": [
28:     {
29:       "id": 115,
30:       "pipeline_id": 370,
31:       "pid": 1,
32:       "name": "runtime-go-v1",
33:       "state": "running",
34:       "started": 1789922046,
35:       "agent_id": 4,
36:       "children": [
37:         {
38:           "id": 460,
39:           "uuid": "01M2ZE324TB4ME2KMTE41H72K1",
40:           "pipeline_id": 370,
41:           "pid": 2,
42:           "ppid": 1,
43:           "name": "git",
44:           "state": "success",
45:           "exit_code": 0,
46:           "started": 1789922047,
47:           "finished": 1789922059,
48:           "type": "clone"
49:         },
50:         {
51:           "id": 461,
52:           "uuid": "01M2ZE324TB4ME2KMTE4R699V8",
53:           "pipeline_id": 370,
54:           "pid": 3,
55:           "ppid": 1,
56:           "name": "runtime-full-go-gate",
57:           "state": "running",
58:           "exit_code": 0,
59:           "started": 1789922059,
60:           "type": "commands"
61:         }
62:       ]
63:     }
64:   ],
65:   "changed_files": [
66:     ".release/org-pool-r9-20260920.md",
67:     ".woodpecker/runtime-go-v1.yml",
68:     "internal/localci/external_storage.go",
69:     "internal/localci/worker_admission_host.go",
70:     "internal/localci/worker_control_root_test.go",
71:     "internal/localci/worker_live_preconditions_test.go"
72:   ],
73:   "pr_draft": true,
74:   "version": "3.18.1",
75:   "title": "Route runtime CI to the dedicated org pool and verify admission preconditions",
76:   "message": "Route runtime CI to the dedicated org pool and verify admission preconditions",
77:   "timestamp": 0,
78:   "sender": "matorclawson",
79:   "author_email": ""
80: }
```

## capacity-failure-readback/RECOVERY.md

SHA256 `f2f2781e8f050903d0d067d4431a92141d6e204c09d86bec79019c49d1a4ea78`

```text
1: # Capacity failure: recovery inputs and boundaries
2: 
3: Port correction is applied as immutable policy org-runtime-worker-20260920-v2, SHA256 74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7. Original v1 remains intact. Original parked launchd label was unloaded after readback; new label org.zeroemployee.zeo.ci.worker.org.20260920.v2 is loaded but parked.
4: 
5: Worker reached ENABLED and provider assigned Runtime pipeline45/workflow115 to agent4. The clone succeeded; runtime-full-go-gate started. The continuous storage check subsequently refused capacity and fenced transport/agent, retaining the owner because guest execution was unresolved during cleanup. Current guest unit MainPID=0, no running containers; retained container71842be83155 exited137. Provider still reports pipeline45 running. No successful job or attestation is claimed. READINESS-07 did not pass and no readiness marker exists; controller activation refused before dispatch.
6: 
7: 128GiB venue with96GiB reserve and20% floor leaves about6.2GiB for use. Current capacity margin is -331880039bytes. Parent reserve still has275167688294bytes margin. Merely retrying cannot work. Guest has a770518016byte transfer archive, but reclaiming that duplicate provides less than1GiB and does not establish enough headroom for the full gate. No files or claims were deleted.
8: 
9: Proposed recovery: increase the sparse venue to192GiB, retaining96GiB reserve and20% floor (approximately57.6GiB usable before filesystem overhead, around51GiB beyond current allocation). This exceeds the earlier explicit128GiB capacity decision and remains unapplied. Preserve current UUID where the storage tooling permits, otherwise follow configuration re-pin review; never assume identity preservation. Re-read actual parent capacity and image/device mapping before preparing exact resize operations.
10: 
11: Before any worker restart: reconcile pipeline45 through supported Woodpecker cancellation/terminal-state readback after proving guest execution ended; retain original logs and exit137. Use qualified zeo ci worker reconcile --runtime-root /Users/rodbot/.local/share/zeo/org-runtime-worker-20260920 --plan org-runtime-worker-20260920-v2 to release ownership only once BOTH admitted repository inventories and guest quiescence pass. Never remove owner manually. Confirm clock/custody/capacity and image/worker digests, then kickstart the existing v2 label. Read live readiness before controller activation.
12: 
13: Standing authority remains installed, expires2026-10-20T16:18:36Z. Bootstrap revocations still due before2026-10-03T00:00:00Z after standing attestation. No production revocation, GitHub mutation, ruleset act, or DuckTyper workload change performed.
```

## capacity-failure-readback/agent.json

SHA256 `b2f3dd35769c12d692d04d133d1f718f272e76d1781a8e851c8df063b375b226`

```text
1: {
2:   "id": 4,
3:   "last_contact": 1789922094,
4:   "no_schedule": true,
5:   "custom_labels": {
6:     "!pool": "zeo-org-20260920",
7:     "platform": "linux/arm64",
8:     "repo": "*"
9:   },
10:   "version": "3.18.1",
11:   "platform": "linux/arm64",
12:   "backend": "docker",
13:   "capacity": 1
14: }
```

## capacity-failure-readback/capacity.json

SHA256 `180cf90ac638132c70ea352e0560a22a962c75ad6e03d6a425fbcb50f2aa6f3d`

```text
1: [
2:   {
3:     "path": "/Volumes/ZeoOrg20260920",
4:     "total_bytes": 137229197312,
5:     "free_bytes": 130193174528,
6:     "floor_bytes": 27445839463,
7:     "reserve_bytes": 103079215104,
8:     "margin_bytes": -331880039
9:   },
10:   {
11:     "path": "/Volumes/AIPEMedia1",
12:     "total_bytes": 1000202272768,
13:     "free_bytes": 647006834688,
14:     "floor_bytes": 200040454554,
15:     "reserve_bytes": 171798691840,
16:     "margin_bytes": 275167688294
17:   }
18: ]
```

## capacity-failure-readback/guest.txt

SHA256 `3a341e59414464326e794c5ba4e8fde050ef23ee6a0f5a402ff75a0026f8a516`

```text
1: MainPID=0
2: 71842be83155 195bad14b6a0 Exited (137) About a minute ago
3: 770518016 /home/rodbot.guest/org-worker-20260920/runtime-image.tar
4: Filesystem      Size  Used Avail Use% Mounted on
5: /dev/root        19G  2.0G   17G  11% /
```

## capacity-failure-readback/observations.json

SHA256 `3ad197c11f89c93b175db065361426d6b8b0e4379436a3b12559b7c166d4b8f1`

```text
1: [
2:   {
3:     "state": "PREPARING",
4:     "at": "2026-09-20T16:33:55.676696Z"
5:   },
6:   {
7:     "state": "ENABLED",
8:     "at": "2026-09-20T16:34:05.81473Z"
9:   },
10:   {
11:     "state": "BLOCKED",
12:     "reason": "ci.storage_capacity_refused\nci.worker_guest_execution_unresolved",
13:     "at": "2026-09-20T16:35:09.945824Z"
14:   }
15: ]
```

## capacity-failure-readback/pipeline45.json

SHA256 `dc8403358700da00f57273468f09a43fca2d398850029988834c61978a970e75`

```text
1: {
2:   "id": 370,
3:   "number": 45,
4:   "author": "matorclawson",
5:   "parent": 0,
6:   "event": "pull_request",
7:   "event_reason": [
8:     ""
9:   ],
10:   "status": "running",
11:   "errors": null,
12:   "created": 1789908846,
13:   "updated": 1789922046,
14:   "started": 1789922046,
15:   "finished": 0,
16:   "deploy_to": "",
17:   "deploy_task": "",
18:   "commit": "3ce22ae73ad5207f599b7a7284351188c9877416",
19:   "branch": "main",
20:   "rerun_count": 0,
21:   "ref": "refs/pull/137/merge",
22:   "refspec": "principal/org-pool-r9-20260920:main",
23:   "author_avatar": "https://avatars.githubusercontent.com/u/261499607?v=4",
24:   "forge_url": "https://github.com/rodriveracom/zero-employee/pull/137",
25:   "reviewed_by": "",
26:   "reviewed": 0,
27:   "workflows": [
28:     {
29:       "id": 115,
30:       "pipeline_id": 370,
31:       "pid": 1,
32:       "name": "runtime-go-v1",
33:       "state": "running",
34:       "started": 1789922046,
35:       "agent_id": 4,
36:       "children": [
37:         {
38:           "id": 460,
39:           "uuid": "01M2ZE324TB4ME2KMTE41H72K1",
40:           "pipeline_id": 370,
41:           "pid": 2,
42:           "ppid": 1,
43:           "name": "git",
44:           "state": "success",
45:           "exit_code": 0,
46:           "started": 1789922047,
47:           "finished": 1789922059,
48:           "type": "clone"
49:         },
50:         {
51:           "id": 461,
52:           "uuid": "01M2ZE324TB4ME2KMTE4R699V8",
53:           "pipeline_id": 370,
54:           "pid": 3,
55:           "ppid": 1,
56:           "name": "runtime-full-go-gate",
57:           "state": "running",
58:           "exit_code": 0,
59:           "started": 1789922059,
60:           "type": "commands"
61:         }
62:       ]
63:     }
64:   ],
65:   "changed_files": [
66:     ".release/org-pool-r9-20260920.md",
67:     ".woodpecker/runtime-go-v1.yml",
68:     "internal/localci/external_storage.go",
69:     "internal/localci/worker_admission_host.go",
70:     "internal/localci/worker_control_root_test.go",
71:     "internal/localci/worker_live_preconditions_test.go"
72:   ],
73:   "pr_draft": true,
74:   "version": "3.18.1",
75:   "title": "Route runtime CI to the dedicated org pool and verify admission preconditions",
76:   "message": "Route runtime CI to the dedicated org pool and verify admission preconditions",
77:   "timestamp": 0,
78:   "sender": "matorclawson",
79:   "author_email": ""
80: }
```

## capacity-failure-readback/retained-owner.json

SHA256 `5467da3e95d6ebd7ecbae0542b5d352630f8e1f520d6e9cfbea8a8fbebf985e6`

```text
1: {"schema":"zeo.worker-admission-owner/v1","root":"/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920","policy_digest":"74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7"}
```
