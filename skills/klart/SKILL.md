---
name: klart
description: "Använd varje gång innan du säger att något är klart, fixat, publicerat eller fungerar – efter ett bygge, en buggfix, en ändring i appen, en körning eller en leverans. Kontroll med bevis så att Gabbe aldrig hittar självklara fel efteråt."
---

# Klart-kontroll

Inget "klart" utan färskt bevis från den här sessionen: kör → läs utdata → jämför med målet → först då påstå något.

Gå igenom och åtgärda – svara inte bara ja:

1. **Gjort det som bads om?** Läs Gabbes ursprungliga ord igen. Allt med, inget tolkat för brett eller för snävt?
2. **Kört på riktigt?** Tester/bygg/skript körda nu, med riktig data. Ingen påhittad testdata som döljer fel.
3. **Visuellt?** Skärmdumpar (dator + mobil, ljust/mörkt) tagna och granskade av dig mot målet. Bifoga dem i svaret.
4. **Hela flödet?** Ändra, töm, öppna igen, ladda om. Uppdateras allt direkt? Hittar man funktionen?
5. **Granskat?** Större ändring → `granskare` körd och blockerande fynd rättade.
6. **Allt som hänger ihop uppdaterat?** Andra ställen som räknar samma sak, tester, README/docs/CLAUDE.md, ändringslogg.
7. **Ute på riktigt?** Committat med svenskt meddelande, pushat (main i egna repon, branch i lagets), publicerat/deployat där det gäller, och att den publicerade versionen faktiskt innehåller ändringen.
8. **Gratis?** Inget nytt som kan kosta, inga schemalagda Actions i privata repon.
9. **Städat?** Tillfälliga filer i scratchpad, inte i repot. Inga nycklar någonstans.
10. **Ärlig rapport:** säg tydligt vad som **inte** är testat och varför.

Svara sedan Gabbe i Gabbes format: vad Gabbe märker, 3–5 punkter, och vad Gabbe behöver göra (eller "Du behöver inte göra något").
