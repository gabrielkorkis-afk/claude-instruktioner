---
name: orkestrera
description: "Använd när en uppgift är stor eller har flera delar – ett nytt projekt, en app med många funktioner, ett svep/batch av körningar, flera repon, eller när Gabbe säger \"kör allt\", \"bygg det\", \"/orkestrera\". Bestämmer om arbetet ska göras direkt, med subagenter eller med parallella sessioner, och hur de styrs."
argument-hint: "[uppgift]"
---

# Orkestrera stora uppgifter

Huvudsessionen är projektledaren. Den håller planen och helheten, delegerar och kontrollerar – den fyller inte sin egen kontext med filutskrifter.

## 1. Välj arbetssätt

| Läge | Gör så här |
|---|---|
| Liten sak, några få filer, steg som beror på varandra | Gör själv direkt. Inga agenter. |
| Stor genomläsning, research, granskning, test | **Subagent** (resultatet tillbaka hit, kontexten hålls ren). Flera oberoende → starta dem i samma meddelande så de går parallellt. |
| Separata arbetsströmmar som tar lång tid, egna repon eller egna PR:er, beräkningsjobb | **Ny session** med `create_session` (ett ansvar per session). |
| Ändring i samma fil från flera håll | Aldrig parallellt – en i taget. |

Tumregel: delegera när delarna är stora och oberoende, eller när genomläsningen annars fyller den här chatten. En subagent blir inte smartare, bara parallell och med färska ögon, och måste läsa in sig från början.

**Verktygen heter olika.** Nedan står molnets namn. I skrivbordsappen: `create_session` = `start_session` (utan taggar), `list_sessions` utan `mine`, `send_message` = `SendMessage` till sessionens `local_…`-id. Där kommer barnens rapporter tillbaka av sig själva, så returkanalen behövs inte.

## 2. Plan och validering först
1. Kör `senior-ingenjor` för plan, funktionslista och uppdelning (hoppa över när planen ryms i några rader).
2. **Validera ett grundfall innan något skalas upp:** bygg/kör den minsta delen och se att den fungerar (ett test, ett konvergerat CFD-fall, en vy med riktig data). Starta aldrig parallella arbetare på en oprövad grund.
3. Kolla att rätt problem löses (rätt fråga, rätt driftpunkt, rätt data).

## 3. Delegera
**Före en ny session:** kolla `list_sessions` (mine) – finns redan en session för samma projekt? Skicka då uppdraget dit med `send_message` i stället för att skapa en dubblett.

**Uppdrag till en session eller subagent ska innehålla:**
- Gabbes ord ordagrant + målet i en mening.
- Vad som redan är gjort/uteslutet, och var relevanta filer ligger.
- Vad den äger (filer/branch/mapp) och vad den inte får röra.
- Hur "klart" ser ut och hur det verifieras (kommando, skärmdump, test).
- Returkanal: hämta först ditt eget session-id med `get_session` (utan argument) och skriv in det: "När du är klar eller blockerad: skicka en kort rapport till session `<förälderns id>` med `send_message` – status (KLAR / KLAR_MED_FRÅGOR / BLOCKERAD), resultat, bevis, och frågor till Gabbe. Bara milstolpar, inga stegräknare."
- "Svara Gabbe på svenska, kort. Push direkt till main i Gabbes egna repon; lagets repon (LiU-Formula-Student) och aero-lowfi-tools i egen branch, aldrig main. Repots egen CLAUDE.md går före."

**create_session:** `source_url` = repots URL, `title` på svenska, `tags` från fasta listan: `er27-produktion`, `aero-design-cfd`, `skola`, `privat`, `jarvis`, `hub`, `meta`. Beräkningsarbetare: be dem committa bara små resultatfiler till en egen resultatbranch.

## 4. Följ upp
- Samla barnens rapporter. Frågor till Gabbe samlas och ställs **i den här sessionen**, så Gabbe slipper gå in i varje barn.
- Har barnet en följdfråga du kan svara på ur kontexten: svara själv med `send_message`.
- Ge Gabbe en kort lägestabell (session | status | resultat | länk) vid milstolpar. Använd `/lagesbild` för hela bilden.

## 5. Kontrollera och leverera
- Kontrollera resultatet själv (diff, körning), lita inte på arbetarnas egna "klart". Lagets repo eller stor ändring: `granskare`. Större bygge med flera flöden: `testare`.
- Kör `/klart`-checken innan du säger att något är klart.
- Arkivera barnsessioner först när Gabbe fått resultatet och inget är öppet.
