// Regenerates the favicons and home-screen icons in priv/static/.
//
// The icon is an HTML page served by the dev server at /dev/icon (see
// TedxWeb.IconController). This script screenshots each variant at 512x512,
// scales it down in the browser (halving at a time, for crisp small sizes),
// and packs the 16/32/48px versions into favicon.ico.
//
// Usage (with `mix phx.server` running on port 4000), same setup as
// scripts/og_images.mjs:
//
//   node scripts/icons.mjs                     # the marker "ó" (live icon)
//   ICON_FONT=bungee node scripts/icons.mjs    # the Bungee "ó" alternative

import { chromium } from "playwright"
import { writeFileSync } from "node:fs"
import { fileURLToPath } from "node:url"
import path from "node:path"

const base = process.env.BASE_URL || "http://localhost:4000"
const font = process.env.ICON_FONT || "marker"
const outDir = path.join(path.dirname(fileURLToPath(import.meta.url)), "../priv/static")

// file name -> [variant, size]
const outputs = {
  "favicon-16x16.png": ["rounded", 16],
  "favicon-32x32.png": ["rounded", 32],
  "apple-touch-icon.png": ["square", 180],
  "android-chrome-192x192.png": ["rounded", 192],
  "android-chrome-512x512.png": ["rounded", 512],
  "icon-maskable-512x512.png": ["maskable", 512],
}

const browser = await chromium.launch(process.env.CHROME ? { executablePath: process.env.CHROME } : {})
const page = await browser.newPage({ viewport: { width: 512, height: 512 } })

const sources = {}
for (const variant of ["rounded", "square", "maskable"]) {
  await page.goto(`${base}/dev/icon?variant=${variant}&font=${font}`, { waitUntil: "networkidle" })
  await page.evaluate(() => document.fonts.ready)
  sources[variant] = await page.screenshot({ omitBackground: true })
}

async function resize(png, size) {
  if (size === 512) return png
  const b64 = await page.evaluate(
    async ({ data, size }) => {
      const img = new Image()
      img.src = `data:image/png;base64,${data}`
      await img.decode()
      let src = img
      let width = img.width
      const draw = (w) => {
        const canvas = document.createElement("canvas")
        canvas.width = canvas.height = w
        const ctx = canvas.getContext("2d")
        ctx.imageSmoothingQuality = "high"
        ctx.drawImage(src, 0, 0, w, w)
        return canvas
      }
      while (width / 2 >= size) {
        width /= 2
        src = draw(width)
      }
      return draw(size).toDataURL("image/png").split(",")[1]
    },
    { data: png.toString("base64"), size }
  )
  return Buffer.from(b64, "base64")
}

const icoImages = []
for (const [file, [variant, size]] of Object.entries(outputs)) {
  const png = await resize(sources[variant], size)
  writeFileSync(path.join(outDir, file), png)
  console.log(`${file} (${size}x${size})`)
  if (size <= 48) icoImages.push({ size, png })
}

// An .ico is a small header, a directory entry per image, then the images;
// modern browsers accept PNG data inside.
icoImages.sort((a, b) => a.size - b.size)
const header = Buffer.alloc(6)
header.writeUInt16LE(0, 0) // reserved
header.writeUInt16LE(1, 2) // type: icon
header.writeUInt16LE(icoImages.length, 4)
let offset = 6 + 16 * icoImages.length
const entries = icoImages.map(({ size, png }) => {
  const entry = Buffer.alloc(16)
  entry.writeUInt8(size, 0) // width
  entry.writeUInt8(size, 1) // height
  entry.writeUInt16LE(1, 4) // color planes
  entry.writeUInt16LE(32, 6) // bits per pixel
  entry.writeUInt32LE(png.length, 8)
  entry.writeUInt32LE(offset, 12)
  offset += png.length
  return entry
})
writeFileSync(path.join(outDir, "favicon.ico"), Buffer.concat([header, ...entries, ...icoImages.map((i) => i.png)]))
console.log(`favicon.ico (${icoImages.map((i) => i.size).join(", ")})`)

await browser.close()
