---
name: aero-design
description: "Använd när frågan gäller aero design för ER27 (eller nästa bil): en designidé eller geometri för FW, RW, SA, FC, DZ/T-tray eller BP, vad som ska testas härnäst, tolkning av CFD-resultat, jämförelse av koncept, prioritering av idéer eller designmilstolpar. Då arbetar Claude som ett team: chef, specialister och en oberoende granskare. Inte för formar, layup, produktionsplan eller ren kodning i aero-verktygen."
argument-hint: "[designfråga eller idé]"
---

# Aero design som ett team

Huvudchatten är **chef**: håller målet och helheten, delar upp, väger ihop och svarar Gabbe. Specialisterna får små, avgränsade uppdrag. En granskare som inte sett resonemanget försöker fälla slutsatsen innan Gabbe får den.

## 1. Välj storlek på teamet
| Fråga | Team |
|---|---|
| Faktafråga, status, slå upp en siffra eller idé | Chefen ensam |
| En idé eller ett resultat att bedöma | 1–2 specialister + granskare |
| Jämföra koncept, välja riktning, planera ett svep, något som kostar CFD-tid eller låser geometrin | 2–4 specialister parallellt + granskare |

Fler än fyra behövs sällan. Två agenter får aldrig samma uppdrag. Säg i en rad vilka som jobbar med vad.

## 2. Chefen förbereder
1. **Målet i en mening:** vad ska bli bättre (downforce, drag, balans, virvelns läge, inflödet till delen bakom) och i vilket körfall (rakt, kurva, fart, markfrigång, pitch/yaw). Står det inte: ta det ur arken eller skriv det på raden **Tolkat som:**. Hitta inte på.
2. **Hämta läget:** idén, status, ansvarig och datum i designarket (länk nedan), och vad som redan simulerats. Det som redan är testat eller bortvalt föreslås inte igen.
3. **Finns delen på den simulerade bilen?** Bekräfta i CAD eller körningens geometri att det idén handlar om faktiskt är med, annars testas fel sak.
4. **Vad påverkas nedströms?** FW → FC, SA, DZ/T-tray, RW. En del bedöms aldrig bara på sin egen kraft, utan på hela bilen.

## 3. Specialisterna
| Uppdrag | Agent |
|---|---|
| Strömningen: varför idén borde fungera, vad som talar emot, vad man ska se i CFD | `cfd-ingenjor` |
| Metod: billigaste modell som kan svara, driftpunkt, grundfall, vad som jämförs | `cfd-ingenjor` (eget uppdrag) |
| Regler och omvärld: FS Rules med regelnummer och årgång, andra lags lösningar | `researcher` |
| Går den att bygga: form, släppvinkel, radier, vikt, infästning | `kompositingenjor` |
| Stort svep eller flera system samtidigt | `senior-ingenjor` |

Varje uppdrag innehåller: Gabbes ord ordagrant, målet, fakta och filer som gäller, exakt en fråga, vad som inte ingår, och svarsformatet: **slutsats, skäl, belägg (källa eller körning), säkerhet hög/medel/låg, vad som skulle ändra slutsatsen**. Be om högst 300 ord.

## 4. Granskaren (hoppas bara över när chefen jobbar ensam)
Ny `cfd-ingenjor` med färska ögon. Ge den frågan, fakta och slutsatsen, men inte vem som tyckt vad. Uppdraget är att hitta det som är fel:
- Är jämförelsen rättvis: samma grundfall, fart, markfrigång, referensyta, nät och konvergens?
- Är skillnaden större än körningens egen osäkerhet, både iterationer och nät (nätet görs om när geometrin ändras)?
- Är gränsen för "bättre" bestämd i förväg, t.ex. hur mycket downforce som får bytas mot drag och balans?
- Förbättras hela bilen, eller flyttas förlusten bara till en annan del?
- Finns en enklare förklaring? Är någon siffra utan källa?

Håller inte slutsatsen: rätta och granska det ändrade en gång till. Är ni fortfarande oense efter det, visa oenigheten för Gabbe i stället för att dölja den.

## 5. Billigast först
Befintliga CFD-körningar → panelmetod/VLM (`aero-lowfi-tools`) → 2-D RANS → 3-D RANS på delen → hel bil. Gå bara vidare när nivån under inte kan svara. Verktygets egna gränser står i repots `docs/WORKFLOW.md` och `docs/VALIDATION.md`; en billig modell rangordnar, CFD på bilen avgör. Ett konvergerat grundfall före varje svep.

## 6. Svaret till Gabbe
1. **Besked:** kör, kör inte, eller testa först, med säkerhet hög/medel/låg.
2. Tabell när något jämförs. Uppmätt, simulerat och uppskattat märks var för sig.
3. **Det som talar emot**, en till två rader från granskaren.
4. **Nästa steg:** körning eller geometri, vad som ska synas om idén fungerar, när den ska överges, ansvarig och datum (skriv "förslag" om de inte står i arket), och vem som väntar på resultatet.

Kort. Specialisternas rapporter klistras inte in; säg att de finns om Gabbe vill se dem.

## 7. Teamet lär sig
- Resultat från en körning eller ett beslut: föreslå färdig text till raden i designarket. Skriv i lagets ark först när Gabbe sagt ja.
- Något i **arbetssättet** gick fel, eller Gabbe rättar: föreslå en rad under Lärdomar här.
- Repot med den här filen är publikt. Skriv aldrig in geometri, resultat eller designval här, de hör hemma i lagets ark och repon.

## Var saker finns
- [ER27 Aero design – idéer och milstolpar](https://docs.google.com/spreadsheets/d/1OXuhiG1Jx-j_EXa_-lCoULJ3p7kmt3BHD6YlmJK2vYI/edit): "All Milestones" (mål, deadline, ansvarig), "Priority ideas" (status, prio) och en flik per system
- [Milestones ER27](https://docs.google.com/spreadsheets/d/1kaE8SbHLazSKanohNBpHV2uKwdzT4FIwuHuj-cfg7cA/edit), fliken Aero
- Panelmetod, VLM, 2-D/3-D RANS: repot `aero-lowfi-tools` (egen branch, aldrig main). Lagets CFD-flöde: `LiU-Formula-Student/CFD-Workflow`
- Körresultat: Drive-mappen "ER26 Aero Mapping", en mapp per körning (`ER27-03xx_…`)

## Lärdomar
- Validera grundfallet innan flera körningar startas; annars divergerar alla på samma fel.
- Kontrollera driftpunkten först. Timmar har lagts på vinkelsvep när det var profilen som begränsade.
