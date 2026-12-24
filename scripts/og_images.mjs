// Regenerates the link-preview cards in priv/static/images/og/.
//
// The cards are HTML pages served by the dev server at /dev/og/:id (see
// TedxWeb.OgController); this script screenshots each one at 1200x630.
//
// Usage (with `mix phx.server` running on port 4000):
//
//   npm install --no-save playwright   # once; uses its bundled Chromium
//   npx playwright install chromium    # once, if Chromium isn't installed
//   node scripts/og_images.mjs
//
// Pass a browser binary to use an installed Chrome instead:
//   CHROME=/Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome node scripts/og_images.mjs

import { chromium } from "playwright"
import { fileURLToPath } from "node:url"
import path from "node:path"

const base = process.env.BASE_URL || "http://localhost:4000"
const outDir = path.join(path.dirname(fileURLToPath(import.meta.url)), "../priv/static/images/og")

const sitemap = await (await fetch(`${base}/sitemap.xml`)).text()
const projects = [...sitemap.matchAll(/\/portfolio\/([a-z0-9_-]+)</g)].map((m) => m[1])
const ids = ["home", "portfolio", ...projects]

const browser = await chromium.launch(process.env.CHROME ? { executablePath: process.env.CHROME } : {})
const page = await browser.newPage({ viewport: { width: 1200, height: 630 } })

for (const id of ids) {
  await page.goto(`${base}/dev/og/${id}`, { waitUntil: "networkidle" })
  await page.evaluate(() => document.fonts.ready)
  await page.screenshot({ path: path.join(outDir, `${id}.jpg`), type: "jpeg", quality: 85 })
  console.log(`og/${id}.jpg`)
}

await browser.close()
