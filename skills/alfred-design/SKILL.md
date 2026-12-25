---
name: alfred-design
description: "Använd när något i Alfred (Gabbes livsdashboard, artefakten https://claude.ai/artifact/2XjkofFcNwZVbVhF5MoPjL) ska byggas, ändras eller göras snyggare: nya kort, flikar, diagram, färger, layout, mobilläge. Även när Jarvis-appen eller andra sidor ska se ut som Alfred. Innehåller Alfreds designsystem (glas och scen) och hur man testar innan man uppdaterar."
---

# Alfreds designsystem: glas och scen

Alfred ska kännas dyrt och genomtänkt, något Gabbe kan titta på hela dagen utan att tröttna. Gabbe har sagt nej till allt som ser ut som AI slop. Följ reglerna här i allt nytt och i allt som ändras.

## Grundtanke
- Gråsvart, lugnt och professionellt. Inga mättade lila/blå gradienter, inga glöd, inga emojis, ingen beige.
- En sak får vara häftig per vy (på Idag: bakgrundsscenen). Allt runt omkring ska vara lika genomarbetat men tyst.
- Visa riktiga siffror från riktig data, aldrig dekorativ grafik. Samma information får inte stå två gånger på samma vy.
- Bygg om en del rent hellre än att lägga fler CSS-lager ovanpå gamla.
- Inget pynt i bakgrunden: inget rutnät, ingen glöd runt ikoner, staplar eller siffror. Undantag: dagens ljusa linje och markören för nu.
- Byggs något på Idag ska det ritas om när man byter till fliken (`route()`), annars hamnar scenen fel när sidan öppnats i en annan flik.

## Färger
| Roll | Värde |
|---|---|
| Bakgrund | `#08090A` |
| Glaspanel | `rgba(15,16,18,.58)`, `backdrop-filter: blur(26px) saturate(1.25)`, kant `rgba(255,255,255,.09)`, svag ljus överkant `inset 0 1px 0 rgba(255,255,255,.09)` |
| Text / dämpad / svag | `#EEEFF0` / `#9A9DA3` / `#5E6167` |
| Huvudfärg | vitt |
| Pågår, klart | grönt `#5BDB82` |
| Sent, fel | rött `#F2554D` |
| Nu, markering | gult `#F0A63A` |

- Bara de tre statusfärgerna, och bara när de betyder något. Allt annat är vitt och grått.
- Diagram: grå staplar och tunna vita linjer, högst en markerad stapel eller punkt i gult. Mållinjer streckade och vita.
- Foton i svartvitt eller kraftigt nedtonade.

## Typografi
- Ett typsnitt: **Outfit** (Google Fonts).
- Tre vikter: **200** för stora siffror, **300** för text, **400** för rubriker och betoning. Aldrig 500–800.
- Textstorlekar, bara dessa: 11 (bildtexter, axlar), 12 (etiketter), 13 (listor), 14 (brödtext), 15 (kortrubriker). Stora siffror 28–54 px i vikt 200, sidrubriker 44–72 px i vikt 200.
- Decimaler och tusental får tonas ned (t.ex. 82,4 där ,4 är grå).
- Inga etiketter i versaler med spärrning.
- Ingen hoptryckt småtext: negativt teckenavstånd bara på stora siffror och rubriker.
- Inga utropstecken eller emojis i texter, inte heller i påminnelser och sammanfattningar.

## Form och luft
- Radier: **18 px** för kort och paneler, **12 px** för rutor inuti, **helt runda** för knappar, etiketter, filter och flikar.
- Luft: **20 px** i stora paneler, **16 px** i små rutor, **10 px** mellan paneler.
- Flikarna är en rund glasrad överst (på mobil en glasrad i botten). "+ Lägg till" uppe till höger öppnar snabbfältet.

## Vyerna
- **Sidhuvud på flikarna:** bild i hela bredden (svartvit, långsam zoom), datum, stor tunn rubrik, en mening som sammanfattar läget, nyckeltal i glasrutor till höger.
- **Idag:** helskärmsscen med bakgrundsväljare (Vinge, Karta, Fjord, Auto):
  - Vinge: uträknade strömlinjer runt en frontvinge i tre element i kolfiberväv; dagen är en ljus strömlinje med passen som punkter och en lysande markör för nu.
  - Karta: NASA-satellitbild över Linköping och Roxen med markörer och streckad rutt för dagens pass.
  - Fjord: Sognefjorden (NASA) som ren bakgrund.
  - Glaspaneler ovanpå: räknare, klart/försenat, återhämtning med sömnkurva, fotokort för träning och LiU FS, att göra nu, dagens schema, träningsmätare, steg, säkert att spendera, och en ruta med nedräkning för pågående/nästa pass.
- **Planering:** veckan som tidslinje (en rad per dag, pass som runda piller), nedräkningskort och lediga luckor.
- **Mobil:** paneler två och två, inget sidledes skrollande, glasmeny i botten.

## Rörelse
- Lite och meningsfull: strömlinjerna rör sig, rutten på kartan flyter, markören för nu pulserar, sidhuvudets bild zoomar långsamt.
- Allt stängs av med `prefers-reduced-motion`.

## Så jobbar du
1. **Läs sidan först.** Artefakten är stor (cirka 6 000 rader). Spara en exakt kopia med `read_file` och sök i den i stället för att läsa allt.
2. **Bygg på en testsida.** Servera kopian lokalt och öppna den i den inbyggda webbläsaren. Den kommer inte åt Gabbes inloggning, så fyll den med testdata (se `testdata.md`).
3. **Titta och döm själv.** Ta skärmdumpar i datorstorlek (1440×900) och mobil (375×812). Jämför med reglerna ovan: färre storlekar, vikter, radier och färger, ingen dubblerad information, inget som klipps eller skrollar i sidled. Rätta och titta igen innan du visar.
4. **Uppdatera Alfred** med `publish_files` eller `edit_version` mot senaste versionen. Säg "uppdaterat", inte "publicerat".
5. **Var ärlig:** säg att det är testat med testdata och inte med Gabbes riktiga data.

För en granskning med nya ögon: kör `/unslop` om den är installerad. Reglerna här vinner när de krockar, till exempel behåller vi småkurvorna på Hälsa och bilderna i sidhuvudena.

Arbetsflöde för inspiration: Gabbe skickar ofta reels. Titta på dem med `/video`, beskriv vad som faktiskt visas och föreslå vad som passar Alfred inom reglerna här.
