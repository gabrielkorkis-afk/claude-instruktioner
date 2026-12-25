---
name: alfred-design
description: "Använd när något i Alfred (Gabbes livsdashboard, artefakten https://claude.ai/artifact/2XjkofFcNwZVbVhF5MoPjL) ska byggas, ändras eller göras snyggare: nya kort, flikar, diagram, färger, layout, mobilläge. Även när Jarvis-appen eller andra sidor ska se ut som Alfred. Innehåller Alfreds designsystem (Banan) och hur man testar innan man uppdaterar."
---

# Alfreds designsystem: Banan

Gabbe valde "Banan" den 25 december 2026 efter många omgångar. Låten (dagen som ljudvåg) är reserv, allt annat är bortvalt. Gabbe har sagt nej till allt som ser ut som AI slop, till skrikiga färger, siffror klistrade på foton, ritade bilar, rattar och affischer. Ja till lugn, mycket luft och tunna linjer.

## Grundtanke
- Varje flik öppnar med **en mörk bild i hela bredden där en linje i bilden visar siffrorna**: banan är dagen (Idag), skivstången är veckans pass (Träning), skålens kant är dagens kalorimål (Mat), löparbanan är nätterna (Hälsa), fjorden är månaden (Ekonomi), kolfibervingens kant är deadlines (Uppgifter).
- Linjen ska alltid följa något som finns i fotot. Aldrig dekorativ grafik, bara riktiga siffror.
- Inga rutor. Innehåll delas av en tunn linje överst och luft. Undantag: knappar man trycker på (pass, måltider, övningar) får en tunn kant.
- Bygg om en del rent hellre än att lägga fler CSS-lager ovanpå.

## Färger
| Roll | Värde |
|---|---|
| Bakgrund | `#050607` |
| Text / meny / dämpad / linje | `#F7F6F2` / `#B5B8BA` / `#93979A` / `#2B2F32` |
| Nu | orange `#FF7A2F` med mjuk glöd, bara för nu och dagens knapp (text `#1C0B00`) |
| Sent, sämre än målet | aprikos `#FF8F5C` |
| Logga och valda knappar | benvitt piller `#F7F6F2`, text `#101214` |

Inget grönt eller rött. Foton är mörka och nedtonade och tonar ut i bakgrunden.

## Typografi
- Ett typsnitt: **Figtree**. 300 för stora siffror, 400 för text, 500 för rubriker.
- Stor siffra i sidhuvudet 104 px (Idag, Träning) eller 84 px, mobil 64 px, teckenavstånd -.045em. Siffror i raden 46 px, mobil 28 px.
- Text 13–17 px, rubriker 20 px. Vanliga meningar, inga versaler.

## Punkter på linjen
Gjort = ihålig (kalendern) eller vit (pass och måltider), nu = orange med glöd, nästa = större vit med namn och tid, sent = aprikos. Heldragen linje bakåt, prickad framåt. Etiketter får inte ligga på linjen eller på varandra, då döljs den minst viktiga.

## Så är det byggt
- `B_SC` har bild, läge och linjens punkter per flik i en tänkt bredd av 1440. `bScene()` ritar, `phModel()` ger varje flik sin siffra och sina punkter, `renderIdag()` sköter Idag. Ny bild: lägg in den i `B_SC` och justera `R` tills linjen följer fotot på en skärmdump.
- Meny överst som ren text. På mobil en rad i botten: Idag, Planering, Logga, Träning, Mer.
- Fråga alltid Gabbe innan nya foton hämtas (namn, källa, storlek).

## Så jobbar du
1. **Läs sidan först.** Artefakten är stor (cirka 6 000 rader). Spara en exakt kopia med `read_file` och sök i den i stället för att läsa allt.
2. **Bygg på en testsida.** Servera kopian lokalt och öppna den i den inbyggda webbläsaren. Den kommer inte åt Gabbes inloggning, så fyll den med testdata (se `testdata.md`).
3. **Titta och döm själv.** Ta skärmdumpar i datorstorlek (1440×900) och mobil (375×812). Jämför med reglerna ovan: färre storlekar, vikter, radier och färger, ingen dubblerad information, inget som klipps eller skrollar i sidled. Rätta och titta igen innan du visar.
4. **Uppdatera Alfred** med `publish_files` eller `edit_version` mot senaste versionen. Säg "uppdaterat", inte "publicerat".
5. **Var ärlig:** säg att det är testat med testdata och inte med Gabbes riktiga data.

För en granskning med nya ögon: kör `/unslop` om den är installerad. Reglerna här vinner när de krockar, till exempel behåller vi småkurvorna på Hälsa, bilderna i sidhuvudena och den orange glöden för nu.

Arbetsflöde för inspiration: Gabbe skickar ofta reels. Titta på dem med `/video`, beskriv vad som faktiskt visas och föreslå vad som passar Alfred inom reglerna här.
