# Om det här repot
Repot är Gabbes globala Claude-upplägg. `CLAUDE.md` i roten är regler för ALLA chattar – inte instruktioner för det här repot. Ändringar här märks i varje ny chatt, så testa innan push.

- Efter att en fil i `agents/` eller `skills/` lagts till, bytt namn eller tagits bort: kör `bash install.sh --filer` så att `FILER.txt` stämmer. Nya chattar hämtar bara filerna som står där.
- Testa: `CLAUDE_HOME=<scratchpad>/test bash install.sh --lokal` och kontrollera att YAML-frontmatter i agenter/skills går att läsa (citera `description` om den innehåller kolon).
- Reserven i `miljo-startskript.sh` är en kort nödlista, ingen kopia av CLAUDE.md. Den ändras bara om en grundregel ändras; klistra då in skriptet i molnmiljöerna igen.
- Repot är publikt: inget hemligt, inga namn på andra personer.
