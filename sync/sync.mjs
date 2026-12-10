// Kopierar CLAUDE.md från det här repot in i alla Gabbes egna repon, som ett
// block överst i deras CLAUDE.md. Resten av varje repos CLAUDE.md lämnas orört.
import { readFileSync } from 'node:fs';

const TOKEN = process.env.SYNC_TOKEN;
const OWNER = process.env.OWNER;
const SELF = process.env.SELF_REPO; // owner/namn för det här repot
const DRY = process.env.DRY_RUN === '1';
if (!TOKEN) { console.log('::warning::SYNC_TOKEN saknas. Se README.md.'); process.exit(0); }

const START = '<!-- gemensamt:start · synkas automatiskt från gabrielkorkis-afk/claude-instruktioner, ändra där och inte här -->';
const END = '<!-- gemensamt:slut -->';
const block = `${START}\n${readFileSync(new URL('../CLAUDE.md', import.meta.url), 'utf8').trim()}\n${END}`;

async function gh(path, init = {}) {
  const res = await fetch('https://api.github.com' + path, { ...init, headers: { authorization: `Bearer ${TOKEN}`, accept: 'application/vnd.github+json', 'x-github-api-version': '2022-11-28', 'user-agent': 'claude-instruktioner-sync', ...(init.headers || {}) } });
  const body = res.status === 204 ? null : await res.json().catch(() => null);
  return { status: res.status, body };
}

export function merge(existing) {
  const s = existing.indexOf(START), e = existing.indexOf(END);
  if (s >= 0 && e > s) return existing.slice(0, s) + block + existing.slice(e + END.length);
  const rest = existing.trim();
  return rest ? `${block}\n\n${rest}\n` : `${block}\n`;
}

async function allRepos() {
  const out = [];
  for (let page = 1; page < 50; page++) {
    const { status, body } = await gh(`/user/repos?affiliation=owner&per_page=100&page=${page}`);
    if (status !== 200) throw new Error(`Kunde inte lista repon (${status}): ${body && body.message}`);
    out.push(...body);
    if (body.length < 100) break;
  }
  return out.filter((r) => r.owner.login.toLowerCase() === OWNER.toLowerCase() && !r.archived && !r.fork && !r.disabled && r.full_name.toLowerCase() !== SELF.toLowerCase());
}

const repos = await allRepos();
console.log(`${repos.length} repon att kolla`);
let changed = 0, failed = 0;
for (const r of repos) {
  const path = `/repos/${r.full_name}/contents/CLAUDE.md`;
  const cur = await gh(`${path}?ref=${encodeURIComponent(r.default_branch)}`);
  if (cur.status === 404 && cur.body && /empty/i.test(cur.body.message || '')) { console.log(`- ${r.name}: tomt repo, hoppar över`); continue; }
  if (cur.status !== 200 && cur.status !== 404) { console.log(`::warning::${r.name}: kunde inte läsa CLAUDE.md (${cur.status})`); failed++; continue; }
  const existing = cur.status === 200 ? Buffer.from(cur.body.content, 'base64').toString('utf8') : '';
  const next = merge(existing);
  if (next === existing) { console.log(`- ${r.name}: redan uppdaterat`); continue; }
  if (DRY) { console.log(`- ${r.name}: skulle uppdateras`); changed++; continue; }
  const put = await gh(path, { method: 'PUT', body: JSON.stringify({ message: 'Synka gemensamma Claude-instruktioner från claude-instruktioner', content: Buffer.from(next, 'utf8').toString('base64'), branch: r.default_branch, ...(cur.status === 200 ? { sha: cur.body.sha } : {}) }) });
  if (put.status === 200 || put.status === 201) { console.log(`- ${r.name}: uppdaterat`); changed++; }
  else if (put.status === 409 && /empty/i.test((put.body && put.body.message) || '')) console.log(`- ${r.name}: tomt repo, hoppar över`);
  else { console.log(`::warning::${r.name}: kunde inte skriva (${put.status}) ${put.body && put.body.message}`); failed++; }
}
console.log(`Klart: ${changed} uppdaterade, ${failed} misslyckades.`);
if (failed) process.exitCode = 1;
