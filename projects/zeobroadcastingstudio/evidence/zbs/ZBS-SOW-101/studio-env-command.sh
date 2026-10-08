( set -C; cat > /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs/data/studio.env ) <<'EOF'
# The running studio's environment, for scripts/deploy/studio.sh (shell syntax; no secrets: THUMB_ENV points at the file that holds them).
# Read from the running studio (ps eww, 2026-10-08). ZBS_PUBLISH_RUNNER stays off (r17 answer 1.3).
BROWSER_PATH='/Users/rodbot/Library/Caches/ms-playwright/chromium-1234/chrome-mac-arm64/Google Chrome for Testing.app/Contents/MacOS/Google Chrome for Testing'
BROADCAST_HOSTNAMES=mac-mini.tail29b7b0.ts.net
THUMB_ENV=/Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio/.env
BROADCAST_PORT=4397
ECAMM_CLOSE_SCENE='(off) Studio Close'
ECAMM_SIDE_SCENE='(off) Studio Side'
EOF
