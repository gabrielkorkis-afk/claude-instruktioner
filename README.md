# Claude-instruktioner

Ett ställe för **hur Claude ska jobba med mig**: regler, roller (agenter) och kommandon. Bara det allmänna – det som gäller ett visst projekt står i det projektets egen `CLAUDE.md`.

## Vad som finns här
| Mapp/fil | Vad det är |
|---|---|
| [`CLAUDE.md`](CLAUDE.md) | Mina regler för alla chattar: svar, byggstandard, git, kostnader, agenter och sessioner |
| [`agents/`](agents) | Roller som Claude startar själv: senior ingenjör, granskare, testare, UI-designer, felsökare, researcher, skribent, kompositingenjör, CFD-ingenjör |
| [`skills/`](skills) | Kommandon: `/orkestrera`, `/lagesbild`, `/klart`, `/overlamning`, `/proffs`, `/ratta` (rätta text före mejl eller teammeddelande), `aero-design` (aero design som ett team: chef, specialister, granskare; används av sig själv vid designfrågor för bilen), `alfred-design` (Alfreds designsystem, används av sig själv när Alfred ska ändras) |
| [`skills/proffs/ordlista.md`](skills/proffs/ordlista.md) | Mina vardagsord → fackord per område. Läses in i varje chatt så att mina frågor alltid tolkas som ett proffs skulle ställa dem |
| [`docs/research.md`](docs/research.md) | Hur andra jobbar mest effektivt (Anthropic, GitHub-samlingar, kända användare) med källor |
| [`docs/lardomar.md`](docs/lardomar.md) | Vad som gick fel i mina egna chattar och vilken regel som förhindrar det nu |
| [`install.sh`](install.sh) | Installerar allt ovan i `~/.claude` |
| [`miljo-startskript.sh`](miljo-startskript.sh) | Startskriptet som ligger i molnmiljöerna (kör install.sh, med reserv om GitHub inte svarar) |

## Hur det kommer in i chattarna
- **Varje ny chatt i Claude Code på webben kör `install.sh` när den startar**, via startskriptet i molnmiljöerna (Default, Aero produktion, jarvis). En ändring här gäller från nästa chatt.
- Ny molnmiljö: klistra in `miljo-startskript.sh` som startskript (Settings → miljön → Setup script), eller be Claude göra det.
- På en egen dator: kör
  ```bash
  curl -fsSL https://raw.githubusercontent.com/gabrielkorkis-afk/claude-instruktioner/main/install.sh | bash
  ```
- Repot är publikt så att chattarna kan hämta det utan nyckel. Det innehåller inget hemligt – lägg aldrig något hemligt här.

## Ändra eller lägga till
- Ny regel: skriv den i `CLAUDE.md` (håll filen kort).
- Ny roll: en fil `agents/<namn>.md` med `name`, `description` ("Use PROACTIVELY när …"), ev. `tools` och `model`.
- Nytt kommando: `skills/<namn>/SKILL.md` med `name` och `description` ("Använd när …").
- Eller be Claude: "lägg till det som regel i mina instruktioner".
