# Studio15 Compose root binding: read-only host review

Runtime715 / Studio15. Owner request msg-ducktyper-ducktyper-eng-r2-terminal-compose-font-root-gap-20261104. No new run, server, fixture, environment/link change or product edit. Product investigation remains Ducktyper-owned.

## Findings

Actual ENG checkout remains 8a68e89df12719bbf355cff5d99976c999bb0cc6 at /Users/rodbot/zeo/seat-gates/ducktyper/ducktyper-studio15-native-8a68-20261104/ducktyper-dt-animationstudio. Physical checkout SHA256 is aaf1196946b2375e3f70f844091be3baebce6566083e08ba5e17e71652810e28.

Read-only metadata/file checks confirm runtime-provision-output/.ducktyper/public/<checkout hash>/fonts links to /Users/rodbot/zeo/media-vault/source/fonts. SpaceGrotesk-Regular.ttf exists with SHA256 637578d47b0e70e02b3eb5056847dd9add17bd683234d28f5d11a6cf66ff2725. The failed newsletter338-output-20261026 public view for this same hash does not exist. This is a different selected output root, not a missing font in the supplied view.

Makefile lines9–13 include .env and export variables. The current checkout .env is a symlink to /Users/rodbot/zeo/seat-gates/ducktyper/newsletter338-delivery-20261026/.env. Only symlink metadata was read; private contents were not read. Worker38067c0f supplies SA_OUTPUT_ROOT and SA_MEDIA_ROOT in the child environment, then invokes ['make','verify'] without command-line root assignments.

GNU Make ordinary file assignments override inherited environment values. This identifies a concrete precedence boundary and strong hypothesis for the stale root. It does not independently establish the actual winning private assignment. An explicit Make override directive would also require separate consideration.

render-cli paths.mjs reads SA_OUTPUT_ROOT live and derives the public view from the physical checkout hash. brand-fonts.ts joins that view at API time. Studio paths.ts caches repoRoot, not this output root. Tagged Node24.19 dotenv source sets environment keys only when absent: Node loading alone is not evidence that existing supplied roots were overwritten. Product subprocess/root tracing remains owner work.

## Proposed entry amendment, not applied

Use the existing bounded worker's native Make argv with these two explicit command-line assignments:

    ['make',
     'SA_OUTPUT_ROOT=/Users/rodbot/zeo/seat-gates/ducktyper/ducktyper-studio15-native-8a68-20261104/runtime-provision-output',
     'SA_MEDIA_ROOT=/Users/rodbot/zeo/media-vault',
     'verify']

These take precedence over ordinary included assignments and carry through recursive Make. Keep pinned tools, source, guards, ceilings, short private TMP and prestart0565 log binding. Before treating the cause as closed, owner should establish sanitized root-only effective value/origin at the real Make/Compose child boundary. Do not dump .env or general environment. Runtime did not run the real Makefile as a query because parsing includes shell expressions and gate-related machinery. A proof must not accidentally start another gate.

No global make -e, shared .env edit, population of the stale root, font fallback, timeout change, Mini fallback or automatic retry is proposed. Any next execution remains under the actual owner/Architect disposition. This review supplies a host entry amendment, not execution authority or qualification.

## Preserved evidence limits

nv1 full failed later Compose, despite Studio133/Postiz26 passing. Historical Mini failures remain unresolved. The nv1 log alias attached at15:54:57 after55032B; the initial unmetered interval remains. The future0565 source closure does not retrospectively qualify nv1.

## Source identity

Full source reads were matched to exact8a68 Git blobs on ENG: Makefile102148B/3a55054c6cebd652bdf6988cd8ae1e37834198c7768de24ecf8d017866ba6c42; paths.mjs40678B/a93be1281da68ac3a93419b2f5fab9571a52800b0d3ae560f56dbf9959a19679; Studio paths.ts6044B/7dbc9eb9843e92f7a9e233dde7d8c787e237b41513c789c75ac5215ca77121f9; brand-fonts.ts4000B/dfab6c124b55ea7abfb901f59bdbb4873b9c44a865c38365fc18af636a27e3b4; compose smoke52824B/16c2a2b9e82b146c0d76c2d32756e12921283f1a87eb60322e39fc1dd4dd4bb6; CLI bin3293B/3017ea64b3a68b37237ed1c1924abb03cc330eaaec9f521585d2ac44cc097893.

Primary references: https://www.gnu.org/software/make/manual/html_node/Environment.html ; https://www.gnu.org/s/make/manual/html_node/Overriding.html ; https://www.gnu.org/s/make/manual/html_node/Override-Directive.html ; https://raw.githubusercontent.com/nodejs/node/v24.19.0/src/node_dotenv.cc (Dotenv::SetEnvironment).
