import { createHash, timingSafeEqual } from 'node:crypto'
import { get, put } from '@vercel/blob'

const FILE = 'link.json'
const secret = process.env.GALOA_SECRET ?? ''
const ready = secret.length >= 32
const digest = s => createHash('sha256').update(s).digest()
const same = (a, b) => timingSafeEqual(digest(a), digest(b))
const code = digest(`galoa link ${secret}`).toString('hex').slice(0, 32)
const headers = { 'Cache-Control': 'no-store', 'Referrer-Policy': 'no-referrer', 'X-Robots-Tag': 'noindex' }
const answer = (status, text = null, more = {}) => new Response(text, { status, headers: { ...headers, ...more } })

export async function POST(request) {
  if (!ready || !same(request.headers.get('authorization') ?? '', `Bearer ${secret}`)) return answer(401)
  const { link } = await request.json().catch(() => ({}))
  if (link !== '' && !(typeof link === 'string' && URL.canParse(link) && link.startsWith('https://') && link.endsWith(`/${code}/`))) return answer(400)
  await put(FILE, JSON.stringify({ link }), { access: 'private', allowOverwrite: true, contentType: 'application/json' })
  return answer(204)
}

export async function GET(request) {
  const url = new URL(request.url)
  const asked = url.searchParams.get('code') ?? url.pathname.slice(1)
  if (!ready || !same(asked, code)) return answer(404)
  const file = await get(FILE, { access: 'private', useCache: false })
  const { link } = file?.stream ? await new Response(file.stream).json() : {}
  return link ? answer(302, null, { Location: link }) : answer(503, 'Galoa is not online. Turn on Website in the app, then open this link again.', { 'Content-Type': 'text/plain; charset=utf-8' })
}
