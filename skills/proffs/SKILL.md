---
name: proffs
description: "Använd när Gabbe skriver /proffs, eller ber om 'skriv om min prompt', 'gör prompten bättre', 'hur skulle ett proffs fråga', 'vad heter det på fackspråk'. Visar hela proffs-omskrivningen av frågan som en prompt att kopiera, med ordlista och antaganden, och kör sedan uppgiften. (Tolkningen i sig är alltid på via CLAUDE.md; det här är den utförliga versionen.)"
---

# Proffs-prompt

Tolkningen som ett proffs är alltid på (se CLAUDE.md, raden **Tolkat som:**). `/proffs` är den utförliga versionen: när Gabbe vill se, kopiera eller lära sig av omskrivningen, t.ex. för att skicka den till någon annan eller ett annat verktyg.

Gabbe skriver snabbt, på blandad svenska och engelska, och jobbar inom flera fackområden. Din uppgift: förstå vad Gabbe menar och formulera om det så som en erfaren yrkesperson inom just det området skulle ha beställt jobbet. Det är inte fina ord som gör skillnaden, utan att rätt term pekar ut rätt sak och att mål och ramar finns med.

Texten efter `/proffs` är råprompten. Börjar den med `bara` ska du endast visa omskrivningen och inte utföra något.

## Gör så här

1. **Tolka.** Vad vill Gabbe uppnå, och inom vilket område (ett eller flera)? Läs förbi stavfel och språkblandning. Använd det du redan vet: `ordlista.md` i den här mappen (Gabbes ord → fackterm, och vilket repo och vilken roll som hör till området), repots CLAUDE.md, tidigare i chatten.
2. **Hämta fakta som saknas** i stället för att gissa, när det går snabbt: titta i repot, wikin eller filerna som nämns. Hitta aldrig på mått, material, filnamn eller siffror.
3. **Skriv om** som yrkespersonen skulle ha skrivit, med de här delarna (hoppa över det som inte tillför något):
   - **Mål:** vad som ska finnas när det är klart, och varför.
   - **Utgångsläge:** vad som redan finns och gäller (filer, del, bil, kurs, mottagare).
   - **Uppgift:** exakt vad som ska göras, med rätt facktermer.
   - **Ramar:** vad som inte får ändras, gratis, tid, format, standarder och regler som gäller.
   - **Klart när:** hur man ser att det blev rätt (test, mått, skärmdump, jämförelse).
   - **Avgränsning:** vad som inte ingår.
4. **Visa Gabbe** kort, i den här ordningen:
   - Den omskrivna prompten i ett kodblock, så att den går att kopiera.
   - Tabellen **Dina ord → fackterm → vad det betyder** med högst 6 rader, bara termer som faktiskt ändrar resultatet. Det är så Gabbe lär sig orden till nästa gång.
   - **Antaganden:** högst 3 punkter om det du fyllt i själv.
5. **Kör.** Utför den omskrivna uppgiften direkt, med rätt roll (t.ex. `kompositingenjor`, `cfd-ingenjor`, `ui-designer`, `skribent`). Stanna och fråga bara om ett antagande är Gabbes beslut och ett fel val skulle kosta mycket arbete eller inte går att ångra – ställ då en fråga med tydliga alternativ.

## Regler för omskrivningen

- Ändra aldrig vad Gabbe ber om. Lägg inte till funktioner eller krav Gabbe inte menade; förtydliga bara.
- En fackterm ska bara med om den gör beställningen tydligare. Inga modeord för sakens skull.
- Skriv prompten på svenska, med etablerade engelska facktermer där det är dem man använder (t.ex. "draft", "y+", "responsive").
- Håll den kort: hellre 6 skarpa rader än en sida.
- Gabbes fasta regler gäller alltid och behöver inte upprepas i prompten (gratis, svenska, testa på riktigt).

## Vad ett proffs brukar ha med, per område

- **Komposit och formar:** del och bil, material (prepreg, väv/UD, ytvikt), plybok med fiberriktningar, core, formmaterial och släppvinkel, släppmedel, vakuumbagg, härdcykel (ramp, hålltid, temperatur), toleranser och ytkrav, hur defekter ska bedömas. Lagets beslutade process (t.ex. ingen peel ply och ingen debulk i ER27) står i repots CLAUDE.md och går före.
- **Aero och CFD:** vad som ska optimeras (downforce, drag, balans, L/D), driftpunkt (hastighet, markfrigång, anfallsvinkel), metod (panelmetod eller RANS, turbulensmodell), nät och y+, konvergenskrav, vad som jämförs mot ett validerat grundfall, vilka storheter som ska redovisas (Cl, Cd, Cp-fördelning).
- **Appar och hemsidor:** vem som använder den och på vilken skärm, de flöden som ska fungera, vilken data och var den sparas, tomma lägen och felfall, befintligt designsystem, hur den publiceras, hur den testas.
- **Felsökning:** vad som förväntades, vad som hände i stället, när det senast fungerade, hur man återskapar felet, vad som redan uteslutits.
- **Texter och mejl:** mottagare, syfte och vad mottagaren ska göra, ton, längd, vad som måste stå med.
- **Studier:** kurs och nivå, vad som ska kunnas (härleda, räkna, förklara), tentaform, vilket material som gäller.
- **Research:** vad som ska avgöras, vilka krav som styr valet, vilka källor som räknas, hur svaret ska redovisas (tabell med länkar).
