---
name: overlamning
description: "Använd när en session blivit lång eller tung (mycket kontext, många timmar, kompakteringar), när arbetet ska fortsätta i en ny session eller av en annan session, eller när Gabbe säger \"överlämning\", \"fortsätt i ny chatt\", \"spara läget\"."
---

# Överlämning

Långa sessioner blir dyra och tappar detaljer. Spara läget i en fil och fortsätt fräscht.

1. **Egna repon:** skriv `docs/LAGE.md` (eller uppdatera den). **Lagets repon (LiU-Formula-Student):** lägg inte lägesfilen i deras PR – skriv innehållet direkt i prompten till den nya sessionen i stället. Innehåll:
   - **Mål** och Gabbes ursprungliga ord.
   - **Klart:** vad som är gjort, med commit/länkar.
   - **Pågår / nästa steg:** numrerat, det viktigaste först.
   - **Beslut och varför** (så de inte ifrågasätts igen) och **saker som visade sig fel** (så de inte provas igen).
   - **Öppna frågor till Gabbe.**
   - **Hur man kör/testar** det som berörs.
   - Aktiva barnsessioner och resultatbrancher.
2. Egna repon: committa och pusha (main; i aero-lowfi-tools egen branch).
3. Om arbetet ska fortsätta direkt: starta en ny session i samma repo (`create_session`, i skrivbordsappen `start_session`, med `source_revision` = aktuell branch om det inte är main) med prompten "Läs docs/LAGE.md och fortsätt med nästa steg. <Gabbes senaste önskemål ordagrant>", och samma tagg. Ge Gabbe länken.
4. Svara kort: var läget sparats och länken till den nya sessionen.
