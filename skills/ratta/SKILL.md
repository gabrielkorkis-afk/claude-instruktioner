---
name: ratta
description: "Använd när Gabbe skriver /ratta, eller ber om 'rätta texten', 'rätta stavning/grammatik', 'korrläs', 'kan du fixa språket', 'gör den här skickbar', eller klistrar in ett mejl eller meddelande som ska skickas till någon. Rättar stavning, grammatik och skiljetecken så att texten kan skickas direkt som mejl eller till teamet, utan att ändra vad den säger."
---

# Rätta text (korrektur)

Gabbe skriver snabbt, ofta på mobilen med diktering, och blandar svenska och engelska. Texten ska bli skickbar som mejl eller meddelande till teamet utan att låta som någon annan har skrivit den.

Texten efter `/ratta` är det som ska rättas. Saknas den: använd texten Gabbe klistrade in i samma meddelande, annars den senaste texten i chatten som ska skickas.

## Lägen (ord direkt efter /ratta)
- *(inget)*: **korrektur**. Bara stavning, grammatik, skiljetecken, stor/liten bokstav, meningsgränser och tydliga dikteringsfel. Ordval, ton, längd och ordning ändras inte.
- `tydligare`: korrektur, plus kortare och tydligare meningar och styckeindelning. Innehåll, ton och ordning behålls.
- `engelska` / `svenska`: korrektur och sedan översättning till det språket, med samma ton. Visa bara den översatta texten. Engelska skrivs brittiskt (mould, not mold), som laget gör, med datum som "13 Jan".
- `utkast <mottagare>`: korrektur och sedan ett utkast i Gmail till mottagaren (se nedan).

## Gör så här
1. **Språk:** rätta på textens eget språk. Engelska facktermer i en svensk text (layup, mould, draft) är rätt och ska stå kvar.
2. **Rätta:**
   - Stavning, böjning (en/ett, de/dem, sin/hans, särskrivning), verbformer och kongruens.
   - Skiljetecken, mellanslag, stor bokstav i början av meningar och på namn.
   - Dikteringsfel där meningen gör ordet uppenbart. Rätta dem och nämn dem under **Ändrat**, så att Gabbe ser vad som tolkades. Ordlistan i `~/.claude/skills/proffs/ordlista.md` har vanliga felhörda ord ("tst" = två st, "lyckor" = luckor).
   - Lagets förkortningar och namn skrivs som laget skriver dem (FW, RW, SA, ER27, Formula Student). Kolla stavningen av namn mot lagets ark eller tidigare i chatten när det går.
3. **Rör inte:** fakta, siffror, datum, mått, namn på personer och företag, länkar, och vad Gabbe lovar eller ber om. Lägg aldrig till innehåll (hälsning, avslutning, ursäkter, artighetsfraser) som inte fanns, utom i läget `tydligare` och då bara om det saknas helt i ett mejl.
4. **Osäkert:** finns det flera rimliga tolkningar, gissa inte. Låt ordet stå, markera det i listan **Kolla** och föreslå vad det kanske ska vara.
5. **Före utskick (mejl och teammeddelanden):** ta med i **Kolla** om
   - det står "bifogar" eller "se bilaga" (glöm inte bilagan),
   - en veckodag saknar datum ("till fredag") eller ett datum och en veckodag inte stämmer ihop: skriv vilket datum det blir,
   - lagets ark eller dokument nämns utan länk (alla använder inte Claude),
   - en del av texten verkar riktad till Claude och inte till mottagaren.
   En text är ett mejl om den har hälsning och avslutning eller Gabbe säger det, annars ett meddelande till teamet (där behövs ingen avslutning).

## Svara så här (inget annat)
1. Den rättade texten i ett kodblock, så att den går att kopiera rakt in i mejlet eller chatten. Behåll radbrytningar och stycken.
2. **Ändrat:** högst 5 korta punkter med de ändringar som spelar roll (inte varje komma). Hoppa över den om bara småfel rättades, och skriv i stället "Bara småfel (stavning och skiljetecken)."
3. **Kolla:** bara om något är osäkert eller saknas. Högst 3 punkter.

Ingen inledning och ingen förklaring av reglerna.

## Utkast i Gmail
Bara när Gabbe skriver `utkast` eller ber om ett utkast. Skapa ett utkast med Gmail-kopplingen (`create_draft`): mottagare, ämnesrad (kort, från textens innehåll, säg vilken du valde) och den rättade texten. **Skicka aldrig.** Säg att utkastet ligger i Gmail och att Gabbe skickar själv. Saknas mottagarens adress: fråga efter den i stället för att gissa.
