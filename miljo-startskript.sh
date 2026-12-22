# Hämtar Gabbes regler, agenter och kommandon (repot claude-instruktioner) när en ny chatt startar.
mkdir -p "$HOME/.claude"
B=https://raw.githubusercontent.com/gabrielkorkis-afk/claude-instruktioner/main
I="$(mktemp)"
if curl -fsSL -m 20 "$B/install.sh" -o "$I" && bash "$I"; then
  :
elif curl -fsSL -m 20 "$B/CLAUDE.md" -o "$HOME/.claude/CLAUDE.md.ny" && [ -s "$HOME/.claude/CLAUDE.md.ny" ]; then
  mv "$HOME/.claude/CLAUDE.md.ny" "$HOME/.claude/CLAUDE.md"
else
  rm -f "$HOME/.claude/CLAUDE.md.ny"
  # Reserv om GitHub inte svarar: bara det viktigaste. Medvetet ingen kopia av CLAUDE.md, den blir gammal.
  [ -s "$HOME/.claude/CLAUDE.md" ] || cat > "$HOME/.claude/CLAUDE.md" <<'REGLER'
# Gabbes instruktioner (kort reserv: repot claude-instruktioner gick inte att hämta)
- Säg i första svaret att de fullständiga reglerna, agenterna och kommandona saknas i den här chatten.
- Svara på svenska, kort och utan jargong. Avsluta med vad jag behöver göra.
- Allt ska vara gratis. Lägg aldrig till något som kan kosta utan att fråga.
- Mina egna repon: main. Lagets repon (LiU-Formula-Student) och aero-lowfi-tools: egen branch, aldrig main.
- Repots egen CLAUDE.md går före. Hitta aldrig på mått, material eller siffror.
- Fråga innan något raderas, skickas eller publiceras för andra. Spara aldrig nycklar i repon eller chatten.
REGLER
fi
rm -f "$I"
true
