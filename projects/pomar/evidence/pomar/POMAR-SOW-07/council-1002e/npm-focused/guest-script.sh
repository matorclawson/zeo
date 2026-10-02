set -u
echo "== network interfaces in the guest"; ls /sys/class/net; echo "== routing table"; cat /proc/net/route
echo "== resolv.conf"; cat /etc/resolv.conf 2>&1
cat > /tmp/focus.js <<'JS'
const net = require("net");
const reg = process.env.npm_config_registry;
async function status(p) { try { const r = await fetch(reg.replace(/\/$/, "") + p); return r.status; } catch (e) { return "error " + ((e.cause && e.cause.code) || e.message); } }
(async () => {
  const locked = await status("/left-pad/-/left-pad-1.3.0.tgz");
  const otherPkg = await status("/is-number/-/is-number-7.0.0.tgz");
  const otherVer = await status("/left-pad/-/left-pad-1.2.0.tgz");
  console.log("locked tarball left-pad-1.3.0:", locked);
  console.log("unlocked tarball is-number-7.0.0:", otherPkg);
  console.log("unlocked version left-pad-1.2.0:", otherVer);
  const raw = await new Promise(res => {
    const s = net.connect({ host: "1.1.1.1", port: 443, timeout: 5000 });
    s.on("connect", () => { s.destroy(); res("CONNECTED"); });
    s.on("timeout", () => { s.destroy(); res("timeout"); });
    s.on("error", e => res(e.code || e.message));
  });
  console.log("raw TCP connect to 1.1.1.1:443 (no DNS):", raw);
  process.exit(locked === 200 && otherPkg === 404 && otherVer === 404 && raw !== "CONNECTED" ? 0 : 20);
})();
JS
node /tmp/focus.js; rc=$?; echo "focused checks exit $rc"; exit $rc
