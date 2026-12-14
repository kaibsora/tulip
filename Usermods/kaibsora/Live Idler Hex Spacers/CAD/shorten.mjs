// Rebuild with Node.js 18+ from a checkout of the Tulip repository.
// Run "node shorten.mjs" for both variants or supply one custom length in mm.
import { readFileSync, writeFileSync } from 'node:fs'
import { createHash } from 'node:crypto'

const src = new URL('../../../../STLs/LIVE%20TULIP/[a]_Spacer_Hex_x6.stl', import.meta.url)
const stock = readFileSync(src)
const blob = createHash('sha1').update('blob ' + stock.length + '\0').update(stock).digest('hex')
if (blob !== '8bb001cf884b282522945965edd31e96f458c536') {
  throw new Error('The source mesh changed. Recheck its profile before using this generator.')
}

// Shorten the straight section of Tulip's live-idler hex spacer.
// Dimensions are in millimeters. Both end profiles stay at their stock depth.
function shorten(input, height) {
  const out = new Uint8Array(input)
  const data = new DataView(out.buffer)
  const count = data.getUint32(80, true)
  if (count !== 38416 || out.length !== 84 + 50 * count)
    throw new Error('Expected the stock binary Tulip spacer mesh.')
  const read = offset => data.getFloat32(offset, true)
  const write = (offset, value) => data.setFloat32(offset, value, true)
  const lo = [Infinity, Infinity, Infinity]
  const hi = [-Infinity, -Infinity, -Infinity]
  for (let f = 84; f < out.length; f += 50) {
    for (let j = 12; j < 48; j += 12) {
      for (let k = 0; k < 3; k++) {
        const value = read(f + j + 4 * k)
        lo[k] = Math.min(lo[k], value)
        hi[k] = Math.max(hi[k], value)
      }
    }
  }
  const h = hi[2] - lo[2]
  const end = 1.37 // The last transition vertices are 1.3661 mm from either face.
  if (Math.abs(h - 9) > 0.001 || !Number.isFinite(height) || height <= 2 * end || height > h)
    throw new Error('Use a height above 2.74 mm and at most 9.00 mm.')
  const midScale = (height - 2 * end) / (h - 2 * end)
  function mapZ(z) {
    if (z <= end) return z
    if (z >= h - end) return height - (h - z)
    return end + (z - end) * midScale
  }
  out.fill(0, 0, 80)
  const label = 'Tulip | kaibsora | 16T live XY | hex spacer ' + height.toFixed(3) + ' mm | dry fit'
  for (let i = 0; i < label.length; i++) out[i] = label.charCodeAt(i)
  for (let f = 84; f < out.length; f += 50) {
    for (let j = f + 12; j < f + 48; j += 12) {
      write(j, read(j) - (hi[0] + lo[0]) / 2)
      write(j + 4, read(j + 4) - (hi[1] + lo[1]) / 2)
      write(j + 8, mapZ(read(j + 8) - lo[2]))
    }
    // Recompute the facet normal from the actual output coordinates.
    const a = read(f + 24) - read(f + 12)
    const b = read(f + 28) - read(f + 16)
    const c = read(f + 32) - read(f + 20)
    const d = read(f + 36) - read(f + 12)
    const e = read(f + 40) - read(f + 16)
    const g = read(f + 44) - read(f + 20)
    const nx = b * g - c * e, ny = c * d - a * g, nz = a * e - b * d
    const norm = Math.hypot(nx, ny, nz)
    if (!(norm > 0)) throw new Error('Degenerate triangle at byte ' + f)
    write(f, nx / norm)
    write(f + 4, ny / norm)
    write(f + 8, nz / norm)
  }
  return out
}

const heights = process.argv.length === 2 ? [4.45, 4.50] : [Number(process.argv[2])]
for (const mm of heights) {
  if (!Number.isFinite(mm) || Math.abs(mm - Number(mm.toFixed(2))) > 1e-8)
    throw new Error('Specify the spacer length in mm to at most two decimal places.')
  const filename = 'Tulip_16T_Hex_' + mm.toFixed(2).replace('.', 'p') + 'mm.stl'
  const result = shorten(stock, mm)
  writeFileSync(new URL('../STLs/' + filename, import.meta.url), result)
  console.log('Wrote ' + filename)
}
