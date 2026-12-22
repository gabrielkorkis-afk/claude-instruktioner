---
name: lagesbild
description: "Använd när Gabbe frågar vad som pågår, vad som är klart, vad som väntar på Gabbe, \"lägesbild\", \"status\", \"vad har jag missat\", eller när en ny dag/vecka börjar. Går igenom alla Gabbes Claude-sessioner och samlar vad som körs, vad som är blockerat och exakt vilka frågor Gabbe behöver svara på."
---

# Lägesbild över alla sessioner

Läs, ändra inget. Skicka inga meddelanden till sessionerna utan att Gabbe ber om det.

I skrivbordsappen heter saker annorlunda: `list_sessions` utan `mine`, och `state` i stället för `status_bucket` (`needs_input` = väntar på dig, `working` = pågår, `unread` = klar att titta på, `idle` = klar). Länka då med `[titel](#local_…)` och svara med `SendMessage`. Appen visar inte alltid molnsessioner; säg det om de saknas.

1. `list_sessions` med `mine: true`, `limit: 100`. Ta med de senaste ~7 dagarna (eller den period Gabbe säger). Hoppa över arkiverade och den här sessionen.
2. Sortera efter `status_bucket`:
   - **Väntar på dig** (`blocked`, eller `post_turn_summary.needs_action` finns)
   - **Pågår** (`working`)
   - **Klar att titta på** (`review_ready`)
   - **Klar** (`completed`)
3. För varje session som väntar på Gabbe: läs den senaste frågan (`list_events` med `kinds: ["assistant"]`, de sista händelserna) och skriv om den som en kort, självständig fråga med alternativ om det finns.
4. Leta efter dubbletter (flera sessioner om samma sak) och gamla blockerade sessioner som troligen är inaktuella.

## Svara så här
**Väntar på dig** – numrerad lista: *projekt* · frågan i en mening · länk `https://claude.ai/code/<session_id>`. Gabbe kan svara här med nummer + svar ("1 ja, 3 nej") – skicka då svaren vidare till rätt session med `send_message`.

**Pågår** och **Klart sedan sist** – en kort tabell: session | vad | resultat i en rad.

Sist: förslag på vad som kan arkiveras eller slås ihop (gör det inte utan ja).
