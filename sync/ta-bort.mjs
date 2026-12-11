// Engångsstädning: tar bort det synkade blocket ur CLAUDE.md i alla Gabbes repon.
// Blev filen tom (den fanns bara för blockets skull) raderas den.
const TOKEN = process.env.SYNC_TOKEN, OWNER = process.env.OWNER, SELF = process.env.SELF_REPO;
if (!TOKEN) { console.log('::error::SYNC_TOKEN saknas.'); process.exit(1); }
const START = '<!-- gemensamt:start';
const END = '<!-- gemensamt:slut -->';
async function gh(path, init = {}) {
  const res = await fetch('https://api.github.com' + path, { ...init, headers: { authorization: `Bearer ${TOKEN}`, accept: 'application/vnd.github+json', 'x-github-api-version': '2022-11-28', 'user-agent': 'claude-instruktioner-stad', ...(init.headers || {}) } });
  return { status: res.status, body: res.status === 204 ? null : await res.json().catch(() => null) };
}
export function strip(text) {
  const s = text.indexOf(START), e = text.indexOf(END);
  if (s < 0 || e < s) return null;
  return (text.slice(0, s) + text.slice(e + END.length)).replace(/^\s+/, '').replace(/\n{3,}/g, '\n\n').trimEnd();
}
const repos = [];
for (let page = 1; page < 50; page++) {
  const { status, body } = await gh(`/user/repos?affiliation=owner&per_page=100&page=${page}`);
  if (status !== 200) throw new Error(`Kunde inte lista repon (${status})`);
  repos.push(...body); if (body.length < 100) break;
}
let failed = 0;
for (const r of repos.filter((x) => x.owner.login.toLowerCase() === OWNER.toLowerCase() && !x.archived && x.full_name.toLowerCase() !== SELF.toLowerCase())) {
  const path = `/repos/${r.full_name}/contents/CLAUDE.md`;
  const cur = await gh(`${path}?ref=${encodeURIComponent(r.default_branch)}`);
  if (cur.status !== 200) { console.log(`- ${r.name}: ingen CLAUDE.md`); continue; }
  const text = Buffer.from(cur.body.content, 'base64').toString('utf8');
  const rest = strip(text);
  if (rest === null) { console.log(`- ${r.name}: inget block`); continue; }
  const msg = 'Ta bort kopian av de gemensamma Claude-instruktionerna (de hämtas nu av varje chatt i stället)';
  const res = rest
    ? await gh(path, { method: 'PUT', body: JSON.stringify({ message: msg, content: Buffer.from(rest + '\n', 'utf8').toString('base64'), sha: cur.body.sha, branch: r.default_branch }) })
    : await gh(path, { method: 'DELETE', body: JSON.stringify({ message: msg, sha: cur.body.sha, branch: r.default_branch }) });
  if (res.status === 200) console.log(`- ${r.name}: ${rest ? 'blocket borttaget, egen text kvar' : 'filen borttagen (innehöll bara blocket)'}`);
  else { console.log(`::warning::${r.name}: misslyckades (${res.status}) ${res.body && res.body.message}`); failed++; }
}
if (failed) process.exitCode = 1;
