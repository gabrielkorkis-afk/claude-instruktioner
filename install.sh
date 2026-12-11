#!/usr/bin/env bash
# Installerar Gabbes Claude-upplägg i ~/.claude:
#   CLAUDE.md          -> ~/.claude/CLAUDE.md        (regler för alla chattar)
#   agents/*.md        -> ~/.claude/agents/          (roller: senior ingenjör, granskare, testare …)
#   skills/<namn>/     -> ~/.claude/skills/<namn>/   (kommandon: /orkestrera, /lagesbild …)
# Körs av molnmiljöernas startskript i varje ny chatt. På en egen dator:
#   curl -fsSL https://raw.githubusercontent.com/gabrielkorkis-afk/claude-instruktioner/main/install.sh | bash
# Från en lokal kopia av repot: bash install.sh --lokal   (fillistan: bash install.sh --filer)
# Avslutar med felkod 1 om inget kunde installeras, så att startskriptet kan använda sin reserv.
# Rör inget utanför ~/.claude. Skriver den över en CLAUDE.md som skiljer sig sparas först en .bak-kopia.
set -u
REPO=gabrielkorkis-afk/claude-instruktioner
DEST="${CLAUDE_HOME:-$HOME/.claude}"
MANIFEST="$DEST/.claude-instruktioner-installerat"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

HERE="$(cd "$(dirname "$0")" 2>/dev/null && pwd)"

# --filer: skriv om fillistan FILER.txt (kör efter att en agent eller skill lagts till/tagits bort).
if [ "${1:-}" = "--filer" ]; then
  cd "$HERE" && { echo CLAUDE.md; ls agents/*.md; find skills -type f | sort; } > FILER.txt
  echo "install.sh: FILER.txt uppdaterad ($(wc -l < FILER.txt) filer)"; exit 0
fi

if [ "${1:-}" = "--lokal" ]; then
  SRC="$HERE"
else
  # Fil för fil via raw.githubusercontent.com: fungerar i nya molnchattar utan att repot är kopplat.
  RAW="https://raw.githubusercontent.com/$REPO/main"
  SRC="$TMP/repo"
  if ! curl -fsSL -m 20 "$RAW/FILER.txt" -o "$TMP/FILER.txt"; then
    echo "install.sh: kunde inte hämta fillistan från $REPO, inget ändrat" >&2; exit 1
  fi
  while IFS= read -r f; do
    [ -n "$f" ] || continue
    case "$f" in /*|*..*) continue ;; esac
    mkdir -p "$SRC/$(dirname "$f")"
    if ! curl -fsSL -m 20 "$RAW/$f" -o "$SRC/$f"; then
      echo "install.sh: kunde inte hämta $f, inget ändrat" >&2; exit 1
    fi
  done < "$TMP/FILER.txt"
fi
[ -s "$SRC/CLAUDE.md" ] || { echo "install.sh: CLAUDE.md saknas, inget ändrat" >&2; exit 1; }

mkdir -p "$DEST/agents" "$DEST/skills"

# Ta bort det vi själva installerade förra gången men som inte längre finns i repot.
if [ -f "$MANIFEST" ]; then
  while IFS= read -r rad; do
    case "$rad" in
      agents/*.md) [ -e "$SRC/$rad" ] || rm -f "$DEST/$rad" ;;
      skills/*)    [ -e "$SRC/$rad/SKILL.md" ] || rm -rf "${DEST:?}/$rad" ;;
    esac
  done < "$MANIFEST"
fi

if [ -f "$DEST/CLAUDE.md" ] && ! cmp -s "$SRC/CLAUDE.md" "$DEST/CLAUDE.md"; then
  cp "$DEST/CLAUDE.md" "$DEST/CLAUDE.md.bak"
fi
cp "$SRC/CLAUDE.md" "$DEST/CLAUDE.md"

: > "$MANIFEST.ny"
n_ag=0; n_sk=0
for f in "$SRC"/agents/*.md; do
  [ -e "$f" ] || continue
  cp "$f" "$DEST/agents/"; echo "agents/$(basename "$f")" >> "$MANIFEST.ny"; n_ag=$((n_ag+1))
done
for d in "$SRC"/skills/*/; do
  [ -f "$d/SKILL.md" ] || continue
  name="$(basename "$d")"
  rm -rf "${DEST:?}/skills/$name"; cp -r "$d" "$DEST/skills/$name"
  echo "skills/$name" >> "$MANIFEST.ny"; n_sk=$((n_sk+1))
done
mv "$MANIFEST.ny" "$MANIFEST"
echo "install.sh: CLAUDE.md, $n_ag agenter och $n_sk skills installerade i $DEST"
