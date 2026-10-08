const fs = require("fs");
const f = process.argv[2];
let t = fs.readFileSync(f, "utf8");
const rep = (re, s) => { if (!re.test(t)) throw new Error("no match " + re); t = t.replace(re, s); };
rep(/const DEST = `[^`]*`;/, "const DEST = `${RT}/server-history-pr196-capacity-20260924`;");
rep(/const WORK = "[^"]*";/, 'const WORK = "/Volumes/ZeoWork/tmp/ducktyper/archival5-20260924";');
rep(/\/\/ Current main eb136212[\s\S]*?\];\n/, `// Current main 3facc125 (pipeline 122 running, request 08ca6048) stays.
const KEEP = [
  "08ca604819e9f3ee46995c6974de63df11a318916172ccf61747d1f28e6b6dcb",
];
`);
rep(/const MOVE = \[[\s\S]*?\];\n/, `const MOVE = [
  ["d64e999f0b9c3774b1ea7975a5fecaa6b3dc3cdbc5061255144feb00d9bcc0d6", 112],
  ["1e9d2ab4bc4b6c85fd2312ac01bc821c6d5f9ec7656a28b45e22f73a8c0ee5d4", 118],
  ["f4e85cfb6b9433eddf6de691191ca58448fb6a90c0a0c53d5dc881dd64db16a2", 119],
  ["4956903ef3debac6d894b866663325f21bc05e8c13af1e2c9a548309810805e7", 120],
  ["7298e40164285858e1ef41b9e56f32e2b0baf9c6edb35d56be7044f699646183", 121],
];
`);
rep(/    "Superseded server records \(previous main e2648a9a[^\n]*",\n/, `    "Superseded server records (previous main eb136212 and c36ac350; merged PR194 e077fb2f; PR195 8f6de003 and its merged head 8bcb4bda) moved out of active source capacity ahead of the next PR's admission, keeping the store under its cap; under the seat's standing archival permission (R-31 amendment 4, R-31c); none is a current candidate by request id or head; limits unchanged, current-main 3facc125 request 08ca6048 (pipeline 122, running) retained, published records left in place, nothing deleted",\n`);
fs.writeFileSync(f, t);
console.log("patched");
