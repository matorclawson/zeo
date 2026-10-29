# AIPE paired merger registration review packet

sow: zeo-rt-SOW-715 / AIPE registration

Authority: Architect ans_651ddf234166fa1d authorizes the smallest two-row delta, matching property-site base policy and workflows false. This is a frozen review artifact; no live config, key, journal, register or actor changed.

Preimage /Library/Application Support/zeomerger/config.json:32827B/SHA256c038b3477c25d9e2bcfaafe6bdca79fadabe238f7b4fd5474e9843194aa30c9c. Expected postimage33047B/SHA25618939a46decc808f7340aab68da0405f0421c278b752426f366114394993b6ae. Minimal patch575B/SHA2563ab7a860d66f5a5cd9b0788ed1ce210fd3e9d22175e70c8670b948d6483c6cae. No live application, source commit, candidate gate, review approval, merge or installed readback claimed.

GitHub API independently verified upstream aipengineer/aipengineer-site ID956610736, fork matorclawson/aipengineer-site ID1437737241 and matching parent. Current profrod-site and zeo-site merger base policies are unchanged-base. All other config fields, installation bindings and expiry remain unchanged.

Paired Council owner candidate: rodriveracom/zeocouncil branchzeocouncil/list-aipengineer-site-v1, head311a4be576dd4ed6d0fc5cd705d04f39a6876dfa/tree7928e5cdada1cf1c8fc64d2195c789c178ede8f7, basefba3c06a60ffe0a87a3ccb6b9d8c887fbbb2e369; deploy/config-v1.json prec5c6601ece4f7b50a7e758bff737a6894912042e118e33659ca21cc920eff26d/post797025cece5deb6688c9b97af9dfd1bdcf80170bd6a41a8a56db1c70bd65bd04. Council reports full signer-sandbox gate still running; no terminal result independently received. Council is author, so Architect names independent reviewer. Do not duplicate that claim or create a second registration campaign.

Merger App installation for aipengineer is an operator-owned click, on his page per Architect. Do not invent an ID or reuse Approver/fork IDs. After installation, only the admitted App-own listing/custody route supplies the ID. Static source read atfc18662 shows missing candidate-owner installation returns an error before token mint; no candidate executable was run and no deployed-version proof is inferred. Mator-approver separately must include the repository for Council doctor.

Next stages: bind this exact data patch in the same reviewed registration transaction, qualify with the owning admitted gate, obtain independent approval, then protected installer applies/rechecks exact config and both App scopes. No seat actor until actual paired configs/mailbox/providerhooks. Missing installation is a truthful refusal, not permission to change guards or keys.

```diff
--- a/merger-config.json
+++ b/merger-config.json
@@ -1101,6 +1101,9 @@
       ],
       "rodriveracom/zeoerp": [
         "zeoerp-maintainer/"
+      ],
+      "aipengineer/aipengineer-site": [
+        "aipengineer-site-maintainer/"
       ]
     },
     "architect_prefix": "architect/",
@@ -1351,6 +1354,11 @@
     "rodriveracom/zeoerp": {
       "id": 1432534440,
       "base_policy": "unchanged-base"
+    },
+    "aipengineer/aipengineer-site": {
+      "id": 956610736,
+      "base_policy": "unchanged-base",
+      "workflows": false
     }
   },
   "live": true,
```
