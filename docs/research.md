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
