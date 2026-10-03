set -u
echo "== identity"; echo "node $(node --version)"; echo "npm $(npm --version)"; echo "registry: ${npm_config_registry:-unset}"; id
cd /work/testdata/pomar-npm-fixture || { echo "no fixture dir"; exit 10; }
export npm_config_cache=/tmp/npm-cache npm_config_update_notifier=false npm_config_audit=false npm_config_fund=false
echo "== npm ci --ignore-scripts"; npm ci --ignore-scripts; rc=$?; echo "npm ci exit $rc"; [ $rc = 0 ] || exit 11
echo "== the installed package"; grep "\"version\"" node_modules/left-pad/package.json
node -e "console.log(\"left-pad works:\", require(\"left-pad\")(\"7\", 3, \"0\"))" || exit 12
echo "== a package the lock does not name, through the registry"; npm view is-number version > /tmp/view.out 2>&1; vrc=$?; tail -2 /tmp/view.out; echo "npm view exit $vrc"
echo "== the public registry directly"; node -e "fetch(\"https://registry.npmjs.org/left-pad\").then(r => { console.log(\"REACHED\", r.status); process.exit(13) }, e => console.log(\"unreachable:\", (e.cause && e.cause.code) || e.message))"; drc=$?
[ $vrc != 0 ] && [ $drc = 0 ] || exit 14
echo "== proof done"
