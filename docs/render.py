"""Render the README cover + section banners from brand.html (Playwright, 2x). Run: python3 docs/render.py [--devto out.png]"""
from pathlib import Path
from urllib.parse import urlencode
import sys
from playwright.sync_api import sync_playwright
DEVTO = sys.argv[sys.argv.index("--devto") + 1] if "--devto" in sys.argv else None  # optional: path for a 1000x420 Dev.to cover
HERE = Path(__file__).resolve().parent
OUT = HERE.parent / "images"; (OUT / "banners").mkdir(parents=True, exist_ok=True)
BANNERS = [
    ("what",   "01", "What It Does",              "Kiro Crew's own Telegram channel, from BotFather to teardown",  "no extra servers",   "tg"),
    ("live",   "02", "See It Live",               "Screenshots from the recorded take, nothing staged",            "real run",           "kiro"),
    ("arch",   "03", "How It Works",              "Long polling out, approval cards back, one owner allowed",      "fail closed",        "tg"),
    ("start",  "04", "Getting Started",           "Bot, token, allow list, approval mode, restart, chat",          "about 10 min",       "ok"),
    ("safety", "05", "Guardrails and Approvals",  "What the agent may do, what it must ask, what it never does",   "3 layers",           "amber"),
    ("prod",   "06", "Production Choices",        "Settings I would keep in a real team, and why",                 "field notes",        "kiro"),
    ("iam",    "07", "Least Privilege IAM",       "Read volumes, tag with one key, never delete",                  "11 / 11 simulated",  "ok"),
    ("debug",  "08", "Troubleshooting",           "The real snags I hit while building this, and the fix",         "10 gotchas",         "amber"),
    ("faq",    "09", "FAQ",                       "Slack or Teams instead, costs, tokens and security",            "quick answers",      "tg"),
    ("series", "10", "Video, Article and Series", "Watch the build, read the write up, more Kiro Crew builds",     "Kiro Crew",          "kiro"),
]
with sync_playwright() as p:
    b = p.chromium.launch()
    pg = b.new_page(viewport={"width": 1280, "height": 640}, device_scale_factor=2)
    pg.goto(f"file://{HERE}/brand.html?w=cover"); pg.wait_for_timeout(700)
    pg.locator("#cover").screenshot(path=str(OUT / "cover.png"))
    if DEVTO:  # Dev.to cover 1000x420 for the article: same artwork, scaled to the wider ratio
        pg.set_viewport_size({"width": 1000, "height": 420})
        pg.goto(f"file://{HERE}/brand.html?w=devto"); pg.wait_for_timeout(700)
        pg.locator("#devto").screenshot(path=DEVTO)
        pg.set_viewport_size({"width": 1280, "height": 640})
    pg.set_viewport_size({"width": 1280, "height": 150})
    for slug, n, t, s, g, c in BANNERS:
        pg.goto(f"file://{HERE}/brand.html?" + urlencode({"w": "banner", "n": n, "t": t, "s": s, "g": g, "c": c})); pg.wait_for_timeout(300)
        pg.locator("#banner").screenshot(path=str(OUT / "banners" / f"{n}-{slug}.png"))
    b.close()
print("rendered", OUT)
