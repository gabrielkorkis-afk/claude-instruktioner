# Research: hur andra jobbar mest effektivt med Claude Code

Sammanställt december 2026 från Anthropics dokumentation, de mest använda agent-samlingarna på GitHub och tips från kända användare (bloggar, Reddit, sammanfattningar av videor och trådar). Det här är underlaget till rollerna i `agents/` och kommandona i `skills/`.

## De vanor som återkommer hos de mest effektiva
1. **Flera parallella sessioner**, en per arbetsström, var och en i egen branch/worktree. Claude Codes skapare kör enligt uppgift ~5 lokalt + 5–10 på webben, och styr många från telefonen. ([support](https://support.claude.com/en/articles/14554000-advanced-claude-code-usage-tips), [sammanfattning](https://www.theneuron.ai/explainer-articles/-claude-codes-creator-just-dropped-his-15-favorite-power-features-most-people-dont-know-about-/))
2. **Ge Claude ett sätt att verifiera sitt arbete** (test, bygg, skärmdump) – kallas "top tip". ([best practices](https://code.claude.com/docs/en/best-practices))
3. **Plan först, sedan genomförande.** Går det snett: planera om i stället för att lappa. ([support](https://support.claude.com/en/articles/14554000-advanced-claude-code-usage-tips))
4. **Låt en annan Claude granska planen och koden** "som staff engineer" – färska ögon hittar mer.
5. **Kort, levande CLAUDE.md** (< 200 rader, bara sådant Claude inte kan läsa ut ur koden). Efter varje rättelse: lägg till regeln. ([best practices](https://code.claude.com/docs/en/best-practices))
6. **Gör du något mer än en gång om dagen: gör en skill/kommando av det.**
7. **Regler som aldrig får brytas läggs i hooks**, inte bara i text.
8. **Rensa kontexten mellan orelaterade uppgifter**; efter två misslyckade rättelser: börja om med bättre uppdrag.
9. **Be uttryckligen om den ambitiösa versionen** – annars byggs det minsta som räcker.
10. **Spara läget i filer** (plan, progress, beslut) för långa jobb, inte i chatten. ([Anthropic engineering](https://anthropic.com/engineering/effective-harnesses-for-long-running-agents))

## Subagent, ny session eller göra själv
- **Subagent:** oberoende delar som kan gå samtidigt, stora genomläsningar/tester som annars fyller huvudkontexten, granskning med färska ögon, jobb som ska vara read-only. Tumregel: 3+ oberoende delar eller 10+ filer. ([Anthropic-blogg](https://claude.com/blog/subagents-in-claude-code))
- **Gör själv:** små uppgifter, beroende steg, ändringar i samma fil.
- **Ny session:** separata arbetsströmmar, egna PR:er, långa beräkningar.
- En subagent är **inte smartare** – den ger parallellism och färska ögon, men kostar tokens och måste samla kontext på nytt.

## Verifiering
- Något som ger godkänt/underkänt: test, bygg, lint, skärmdump mot målet.
- Kräv **bevis** (kommando + utdata, skärmdump), inte "alla tester gröna". Det finns många rapporter om agenter som påstått framgång utan att ha kört något.
- Granskare ska behandla implementerarens rapport som **overifierade påståenden** och kontrollera själv. ([obra/superpowers](https://github.com/obra/superpowers))
- Be granskaren hoppa över stil – en granskare som ombeds hitta fel hittar alltid *något*.

## Bra uppdrag till agenter och sessioner
- Fil, symptom, och hur "klart" ser ut.
- Vad som redan är uteslutet; vad den äger och inte får röra.
- Format på svaret (kort status + resultat + bevis), långa rapporter till fil.
- Klistra aldrig in hela historiken – ge en kort brief.

## Agent-samlingar på GitHub – vad som är värt något
Lästa: [wshobson/agents](https://github.com/wshobson/agents), [VoltAgent/awesome-claude-code-subagents](https://github.com/VoltAgent/awesome-claude-code-subagents), [obra/superpowers](https://github.com/obra/superpowers), [anthropics/skills](https://github.com/anthropics/skills), [anthropics/claude-plugins-official](https://github.com/anthropics/claude-plugins-official) (feature-dev), [SuperClaude](https://github.com/SuperClaude-Org/SuperClaude_Framework), [davila7/claude-code-templates](https://github.com/davila7/claude-code-templates), [hesreallyhim/awesome-claude-code](https://github.com/hesreallyhim/awesome-claude-code).

- **Värdefullt:** planerare/arkitekt, granskare (read-only), testare, felsökare, research, dokumentation, några domänspecialister.
- **Brus:** hundratals språkagenter ("python-pro") som bara upprepar vad modellen redan kan, påhittade protokoll mellan agenter, 300-radersfiler.
- **Description styr valet:** skriv vad agenten gör + "Use PROACTIVELY när …" så att huvudsessionen väljer den själv.
- **Read-only på riktigt:** begränsa `tools:` för granskare i stället för att bara be dem låta bli.
- **Modell per roll:** starkast för planering och granskning, mellannivå för test/research/text.
- **Anthropics feature-dev-flöde:** utforska parallellt → förtydliga → 2–3 arkitekturförslag → bygg → 3 granskare med olika fokus.
- **Superpowers-flödet:** plan → en färsk arbetare per uppgift → granskning efter varje uppgift → slutgranskning; status DONE / DONE_WITH_CONCERNS / BLOCKED.

## Fallgropar
- För många parallella agenter: din egen granskning blir flaskhalsen, och saker tappas mellan grenar. ([Simon Willison](https://simonwillison.net/2025/Oct/5/parallel-coding-agents/))
- Orkestreraren samlar på sig dyr kontext – håll huvudsessionen ren. ([Martin Fowler](https://martinfowler.com/articles/orchestrator-tax.html))
- Lång CLAUDE.md och VERSALER-regler gör att Claude övertillämpar eller missar regler.
- Två agenter i samma fil samtidigt.

## Molnsessioner och mobil
- Molnsessioner fortsätter när datorn är stängd; startskript i miljön gör att allt finns på plats direkt. ([docs](https://code.claude.com/docs/en/claude-code-on-the-web))
- Från mobilen: starta och styra sessioner, svara på frågor, låta Claude bevaka en PR. ([mobil](https://code.claude.com/docs/en/mobile.md))
- Teleport tar en molnsession till terminalen (`claude --teleport`), kräver pushad branch.

## Textkorrektur: vad QuillBot, Grammarly m.fl. gör som /ratta inte gjorde
Sammanställt 21 december 2026. Underlag till `skills/ratta/SKILL.md`.

1. **Flyt är ett eget läge, skilt från omskrivning.** QuillBots Fluency rättar grammatik och läsbarhet med så få ändringar som möjligt och nästan inga synonymbyten. Gamla /ratta stannade vid rena fel. ([QuillBot: What are modes?](https://help.quillbot.com/hc/en-us/articles/35854318883351))
2. **Tydlighet räknas som en egen sorts fel.** Grammarly skiljer correctness (stavning, grammatik, skiljetecken) från clarity (lättare att förstå) och ger båda till alla användare. ([Grammarly](https://www.grammarly.com/blog/better-writing-with-grammarly))
3. **Lägen för mottagaren:** Formal för jobb och studier, Simple för lättläst, Shorten för färre ord med samma innebörd. /ratta hade bara `tydligare`. ([QuillBot](https://help.quillbot.com/hc/en-us/articles/35854318883351))
4. **Tonen kontrolleras:** Grammarlys tone detector visar hur texten låter innan den skickas och föreslår omskrivningar där tonen kan missförstås. ([Grammarly](https://www.grammarly.com/blog/product/tone-rewrite-suggestions/), [TechCrunch](https://techcrunch.com/2020/09/29/grammarly-launches-new-features-to-improve-your-business-writing))
5. **Onödiga ord och talspråk flaggas:** Microsoft Editor har conciseness (ordrika fraser, för många bindeord) och formality (slang, talspråk, sammandragningar) som egna kategorier. ([Microsoft](https://support.microsoft.com/office/check-grammar-spelling-and-more-in-word-0f43bf32-ccde-40c5-b16a-c6a282c0d251), [Wikipedia](https://wikipedia.com/wiki/Microsoft_Editor))
6. **Stilförslag är förslag, inte regler.** Verktygen skiljer på fel (rättas) och förbättringar (skribenten väljer). Därför visar /ratta det viktigaste under Ändrat. ([Microsoft](https://support.microsoft.com/word/microsoft-editor-checks-grammar-and-more-in-documents-mail-and-the-web))
7. **Meningar med flyt:** Språkrådet råder att varva korta (upp till ca 10 ord) och längre (upp till ca 25 ord) meningar, ha verbet tidigt och en tanke per mening. ([Isof: Varva kortare och längre meningar](https://www.isof.se/svenska-spraket/klarsprak/klarsprakshjalpen/skriv-klarsprak/skriv-meningar-med-flyt/fordjupning-skriv-meningar-med-flyt/varva-kortare-och-langre-meningar), [Låt verb vara verb](https://www.isof.se/svenska-spraket/klarsprak/klarsprakshjalpen/skriv-klarsprak/anvand-ord-som-lasarna-forstar/fordjupning-anvand-ord-som-lasarna-forstar/lat-verb-vara-verb))
8. **Kommatering efter satser:** komma mellan huvudsatser med och, eller, men, och aldrig bara komma vid satsradning i längre meningar. ([Frågelådan: Hur ska man kommatera?](https://frageladan.isof.se/faqs/30975), [Komma före och](https://frageladan.isof.se/faqs/22623))
9. **De/dem och särskrivning har enkla test:** vi/oss-testet, "de" vid tvekan, "dom" bara i vardagliga texter; sammansättningar skrivs ihop, bindestreck vid flerordsnamn. ([Frågelådan: de och dem](https://frageladan.isof.se/faqs/25461), [dom](https://frageladan.isof.se/faqs/30753), [ihop eller isär](https://frageladan.isof.se/faqs/21159))
10. **Verktygen är svaga på svenska, så skillen måste kunna reglerna själv.** LanguageTools öppna svenska kontroll hittade i test 21 dec 2026 bara stavfel ("elle rtänkte", stor bokstav) och ingen satsradning eller saknad preposition. QuillBot Fluency svarade på engelska på den svenska testtexten och tappade en av två frågor. Det finns ingen oberoende svensk jämförelse. ([tech-insider.org](https://tech-insider.org/sv/stavningskontroll-svenska-grammarly-vs-deepl-write-vs-languagetool-vs-chatgpt-2026/), [QuillBot om sig själv mot Grammarly, partiskt](https://quillbot.com/blog/writing/quillbot-vs-grammarly/))
