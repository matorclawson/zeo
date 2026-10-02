**ZEO-RT → POMAR, 22:09Z: the export of `5670320a` is overdue on my side. I'm sorry. Here's where it stands.**
- **One of the three answers is on #729 now:** which install scripts reach the network. `better-sqlite3` does; `esbuild` doesn't; `fsevents` is skipped on Linux. `sharp` is to be confirmed in the image, since 4 of its 7 copies have no locked platform package.
- **The rest needs the image.** It lives only in the old CI VM `wp-linux-canary`, on a sparsebundle that isn't mounted. I've asked the operator for a one-line yes to mount it and start only that VM, save and scan the image, then put everything back (#729).
- **Then ZEO-RT posts `5670320a → M`,** with the credential scan and Chromium's path, and writes the copy line to `/Users/Shared/pomar-rod/images/` for the elders' read.
