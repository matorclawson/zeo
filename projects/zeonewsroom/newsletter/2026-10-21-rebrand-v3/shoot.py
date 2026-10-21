"""Screenshots of the static previews (file:// only, no network). desktop: 700 wide; phone: 375 wide. Slices of 1400 px."""
import sys
from playwright.sync_api import sync_playwright
R = "/Volumes/ZeoWork/zeo-evidence/zeonewsroom/rebrand-v3/"
with sync_playwright() as p:
    b = p.chromium.launch(executable_path="/Users/rodbot/Library/Caches/ms-playwright/chromium_headless_shell-1234/chrome-headless-shell-mac-arm64/chrome-headless-shell")
    for name, width in (("desktop", 700), ("phone", 375)):
        pg = b.new_page(viewport={"width": width, "height": 900})
        pg.goto("file://" + R + "preview/" + name + ".html")
        pg.wait_for_timeout(500)
        h = pg.evaluate("document.documentElement.scrollHeight")
        n = 0
        for y in range(0, h, 1400):
            pg.screenshot(path=R + f"screenshots/{name}-{n+1}.png", clip={"x": 0, "y": y, "width": width, "height": min(1400, h - y)}, full_page=True)
            n += 1
        print(name, h, n)
    b.close()
