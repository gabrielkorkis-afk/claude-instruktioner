#!/usr/bin/env bash
# Installerar Gabbes Claude-upplägg i ~/.claude:
#   CLAUDE.md          -> ~/.claude/CLAUDE.md        (regler för alla chattar)
#   agents/*.md        -> ~/.claude/agents/          (roller: senior ingenjör, granskare, testare …)
#   skills/<namn>/     -> ~/.claude/skills/<namn>/   (kommandon: /orkestrera, /lagesbild …)
# Körs av molnmiljöernas startskript i varje ny chatt. Går också att köra lokalt:
#   curl -fsSL https://raw.githubusercontent.com/gabrielkorkis-afk/claude-instruktioner/main/install.sh | bash
# Med en lokal kopia av repot: bash install.sh --lokal
set -u
REPO=gabrielkorkis-afk/claude-instruktioner
DEST="${CLAUDE_HOME:-$HOME/.claude}"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

if [ "${1:-}" = "--lokal" ]; then
  SRC="$(cd "$(dirname "$0")" && pwd)"
else
  if ! curl -fsSL -m 30 "https://codeload.github.com/$REPO/tar.gz/refs/heads/main" -o "$TMP/repo.tgz" \
     || ! tar -xzf "$TMP/repo.tgz" -C "$TMP"; then
    echo "install.sh: kunde inte hämta $REPO" >&2
    exit 1
  fi
  SRC="$(find "$TMP" -mindepth 1 -maxdepth 1 -type d | head -n1)"
fi

[ -s "$SRC/CLAUDE.md" ] || { echo "install.sh: CLAUDE.md saknas i $SRC" >&2; exit 1; }

mkdir -p "$DEST/agents" "$DEST/skills"
cp "$SRC/CLAUDE.md" "$DEST/CLAUDE.md"
n_ag=0; n_sk=0
for f in "$SRC"/agents/*.md; do [ -e "$f" ] || continue; cp "$f" "$DEST/agents/"; n_ag=$((n_ag+1)); done
for d in "$SRC"/skills/*/; do
  [ -f "$d/SKILL.md" ] || continue
  name="$(basename "$d")"
  rm -rf "$DEST/skills/$name"; cp -r "$d" "$DEST/skills/$name"; n_sk=$((n_sk+1))
done
echo "install.sh: CLAUDE.md, $n_ag agenter och $n_sk skills installerade i $DEST"
