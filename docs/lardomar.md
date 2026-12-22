# Lärdomar från mina egna chattar

Genomgång av ~15 tidigare sessioner (hub, ER27-appen, aero/CFD, Jarvis, skola) i december 2026. Varje lärdom har blivit en regel i `CLAUDE.md`, en agent eller ett kommando.

| Vad som hände | Regel nu | Var |
|---|---|---|
| Parallella CFD-körningar startades innan grundfallet konvergerade – alla divergerade, flera omstarter | Validera ett grundfall innan något skalas upp | `/orkestrera`, `cfd-ingenjor` |
| Timmar av vinkelsvep vid fel driftpunkt; det var profilen som var problemet | Kolla att rätt fråga och rätt driftpunkt används först | `senior-ingenjor`, `cfd-ingenjor` |
| Långa körningar dog vid tidsgränsen för bakgrundsjobb | Starta långa jobb frikopplade med logg till fil | `cfd-ingenjor` |
| Barnsessioner rapporterade sällan tillbaka; jag fick gå in i varje | Returkanal till föräldern, frågor samlas i föräldern | `/orkestrera`, `/lagesbild` |
| Många sessioner blev stående blockerade med obesvarade frågor | En samlad lista över allt som väntar på mig | `/lagesbild` |
| Dubbletter: flera sessioner om samma projekt | Kolla befintliga sessioner innan en ny skapas | `CLAUDE.md`, `/orkestrera` |
| Statusspam ("steg 500 av 3000") | Bara milstolpar, resultat och blockeringar | `/orkestrera`, `cfd-ingenjor` |
| Arbetare svarade på engelska, ändringar hamnade på sidobranch | Svenska och push till main i egna repon står i varje uppdrag | `/orkestrera` |
| Funktion testad med påhittat exempel – fungerade inte alls på riktig data | Testa med riktig data | `testare`, `/klart` |
| Visuellt resultat var dåligt och Claude frågade "vad var värst" | Granska egna skärmdumpar mot målet innan leverans | `ui-designer` |
| UI-buggar som jag fick hitta själv (uppdateras inte direkt, går inte att välja bort, svårt att hitta) | Klicka igenom hela flöden, kolla att det går att hitta | `testare`, `ui-designer` |
| För många "ska jag …?" | Gör nästa självklara steg; fråga bara om riktiga beslut | `CLAUDE.md`, `senior-ingenjor` |
| Ändrade för mycket ("inget automatiskt" blev "förbjudet") | Minsta ändring när något befintligt justeras | `CLAUDE.md` |
| Jargong och långa svar | Ingen jargong, korta svar | `CLAUDE.md`, `skribent` |
| Lösningar som krävde nycklar, Actions och betalning | Enklaste gratislösningen | `CLAUDE.md`, `granskare` |
| Kodgranskning i lagets repo krävde i efterhand tydliga namn, korta funktioner och motiverad design | Lagets standard i granskningen | `granskare` |
| En session växte till väldigt mycket kontext och blev dyr | Spara läget och fortsätt i ny session | `/overlamning` |
| App och skript räknade samma sak och gled isär | En källa till sanning, eller test som jämför dem | `senior-ingenjor`, `granskare` |
| Förslag på metoder som laget redan valt bort | Lagets rutiner går före läroboken | `kompositingenjor` |
| Planering, granskning och test staplades på varandra även för små saker, fast nyare modeller (Opus 5.6) kontrollerar sig själva | Rollerna används när uppgiften är stor nog, riktiga körningar och skärmdumpar är kvar | `CLAUDE.md`, `/klart`, `/orkestrera` |
| Uppdrag sa "pusha till main" även för aero-lowfi-tools, som delas av flera | Repots egen CLAUDE.md går före | `CLAUDE.md`, `/orkestrera` |
