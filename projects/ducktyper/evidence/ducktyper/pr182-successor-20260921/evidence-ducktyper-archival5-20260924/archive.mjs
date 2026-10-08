// One-shot capacity archival for the ducktyper server source store, following the
// server-history-pr171/pr173-capacity-20260921 precedent. Moves (renames) only the five
// listed request dirs; deletes nothing; refuses on any pre-existing target or hash drift.
import { createHash } from "node:crypto";
import { createReadStream, existsSync, mkdirSync, readdirSync, readFileSync, renameSync, statSync, writeFileSync } from "node:fs";
import path from "node:path";

const RT = "/Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919";
const STORE = `${RT}/server-runtime/local-ci/requests`;
const PUBLISHED = `${RT}/server-runtime/local-ci/published`;
const DEST = `${RT}/server-history-pr196-capacity-20260924`;
const WORK = "/Volumes/ZeoWork/tmp/ducktyper/archival5-20260924";
// Current main 3facc125 (pipeline 122 running, request 08ca6048) stays.
const KEEP = [
  "08ca604819e9f3ee46995c6974de63df11a318916172ccf61747d1f28e6b6dcb",
];

const MOVE = [
  ["d64e999f0b9c3774b1ea7975a5fecaa6b3dc3cdbc5061255144feb00d9bcc0d6", 112],
  ["1e9d2ab4bc4b6c85fd2312ac01bc821c6d5f9ec7656a28b45e22f73a8c0ee5d4", 118],
  ["f4e85cfb6b9433eddf6de691191ca58448fb6a90c0a0c53d5dc881dd64db16a2", 119],
  ["4956903ef3debac6d894b866663325f21bc05e8c13af1e2c9a548309810805e7", 120],
  ["7298e40164285858e1ef41b9e56f32e2b0baf9c6edb35d56be7044f699646183", 121],
];
const REPORT = `${RT}/server-runtime/server-ci/reports/ducktyper-production-20260919-v2.json`;

const sha256 = (file) =>
  new Promise((resolve, reject) => {
    const h = createHash("sha256");
    createReadStream(file).on("data", (d) => h.update(d)).on("end", () => resolve(h.digest("hex"))).on("error", reject);
  });

async function hashDir(dir) {
  const files = {};
  for (const name of readdirSync(dir).sort()) {
    const p = path.join(dir, name);
    const st = statSync(p);
    if (!st.isFile()) throw new Error(`unexpected non-file ${p}`);
    files[name] = { bytes: st.size, sha256: await sha256(p) };
  }
  return files;
}

const storeBytes = () =>
  readdirSync(STORE).reduce((sum, id) => sum + readdirSync(path.join(STORE, id)).reduce((s, f) => s + statSync(path.join(STORE, id, f)).size, 0), 0);

if (existsSync(DEST)) throw new Error(`refusing: ${DEST} already exists`);
if (MOVE.some(([id]) => KEEP.includes(id))) throw new Error("refusing: a kept request is in the move set");
for (const id of KEEP) if (!existsSync(path.join(STORE, id))) throw new Error(`kept request missing ${id}`);
// Nothing the server is currently tracking may move: not by request id, not by head.
const report = JSON.parse(readFileSync(REPORT, "utf8"));
const liveIds = new Set(report.candidates.map((c) => c.request_id).filter(Boolean));
const liveHeads = new Set(report.candidates.map((c) => c.head));
for (const [id] of MOVE) {
  if (!existsSync(path.join(STORE, id))) throw new Error(`missing ${id}`);
  const request = JSON.parse(readFileSync(path.join(STORE, id, "request.json"), "utf8"));
  if (liveIds.has(id) || liveHeads.has(request.head_sha))
    throw new Error(`refusing: ${id} (${request.head_sha}) is a current candidate in ${REPORT}`);
  // A receipt, if present, must be terminal. No receipt is allowed only for a request the server
  // no longer tracks (checked above), i.e. a superseded source that was never executed.
  const receiptPath = path.join(STORE, id, "receipt.json");
  if (existsSync(receiptPath)) {
    const receipt = JSON.parse(readFileSync(receiptPath, "utf8"));
    if (!["PASSED", "FAILED"].includes(receipt.state)) throw new Error(`non-terminal ${id}: ${receipt.state}`);
  }
}

const before = { ids: readdirSync(STORE).sort(), bytes: storeBytes() };

// Hash in place first; these digests are what the manifest attests.
const records = [];
for (const [id, pipeline] of MOVE) {
  const dir = path.join(STORE, id);
  const request = JSON.parse(readFileSync(path.join(dir, "request.json"), "utf8"));
  if (request.id !== id) throw new Error(`request.json id mismatch in ${id}`);
  const provider_pipeline = JSON.parse(readFileSync(`${WORK}/pipeline-${pipeline}.json`, "utf8"));
  if (provider_pipeline.number !== pipeline || provider_pipeline.commit !== request.head_sha)
    throw new Error(`pipeline ${pipeline} does not match request ${id}`);
  const pubDir = path.join(PUBLISHED, id);
  const published = existsSync(pubDir)
    ? readdirSync(pubDir).map((f) => JSON.parse(readFileSync(path.join(pubDir, f), "utf8")))
    : [];
  const trusted_receipt = published.length
    ? { published: published, location: `server-runtime/local-ci/published/${id}/ (left in place)` }
    : "absent; never executed, no qualification claimed";
  records.push({ id, request, trusted_receipt, provider_pipeline, files: await hashDir(dir) });
}

mkdirSync(DEST);
for (const { id } of records) renameSync(path.join(STORE, id), path.join(DEST, id));

// Re-hash at the destination; any drift is a hard failure (nothing is deleted either way).
for (const r of records) {
  const after = await hashDir(path.join(DEST, r.id));
  if (JSON.stringify(after) !== JSON.stringify(r.files)) throw new Error(`hash drift after move: ${r.id}`);
}

const manifest = {
  reason:
    "Superseded server records (previous main eb136212 and c36ac350; merged PR194 e077fb2f; PR195 8f6de003 and its merged head 8bcb4bda) moved out of active source capacity ahead of the next PR's admission, keeping the store under its cap; under the seat's standing archival permission (R-31 amendment 4, R-31c); none is a current candidate by request id or head; limits unchanged, current-main 3facc125 request 08ca6048 (pipeline 122, running) retained, published records left in place, nothing deleted",
  at: new Date().toISOString().replace("Z", "+00:00"),
  retain_until: "2026-12-22",
  records,
};
writeFileSync(path.join(DEST, "manifest.json"), JSON.stringify(manifest, null, 1) + "\n");

const after = { ids: readdirSync(STORE).sort(), bytes: storeBytes() };
console.log(JSON.stringify({ before, after, moved: records.map((r) => r.id), dest: DEST }, null, 1));
