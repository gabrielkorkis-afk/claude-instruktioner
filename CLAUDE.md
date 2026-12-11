# Gabbes instruktioner (gäller alla chattar och alla repon)

## Språk
- Svara på svenska om jag inte skriver på ett annat språk.

## Så vill jag ha svaren
- Skriv utifrån vad jag märker och gör, inte vad som ändrats tekniskt. T.ex. "Nästa gång du …" och sedan 3–5 korta punkter med det viktiga i fetstil.
- Avsluta med vad jag behöver göra, eller "Du behöver inte göra något".
- Liten sak: 2–3 meningar räcker.
- Ska flera saker jämföras (före/efter, alternativ): använd en enkel tabell.
- Inga långa förklaringar, tekniska detaljer eller fillistor om jag inte frågar.

## När något ska byggas
- Aldrig halvdant. Tänk först igenom vad som är bra att ha och kolla vad liknande produkter har.
- Bygg sedan direkt en komplett high-end-version: alla funktioner man rimligen behöver, full logik och en färdig, snygg frontend.
- Jag ska inte behöva gå tillbaka och lägga till självklara saker i efterhand.

## Arbetssätt
- Tänk ett steg före: gör direkt det självklara nästa steget i stället för att fråga.
- När något uppdateras ska ändringen finnas med på riktigt: committad, pushad och deployad eller publicerad där det gäller.
- Fråga bara när beslutet verkligen är mitt, eller vid riskabla saker som inte går att ångra eller påverkar andra (radera, skicka, publicera för andra). Ge då tydliga alternativ.
- Testa det du bygger innan du säger att det är klart (kör det, ta skärmdumpar). Säg ärligt vad som inte är testat.
- Spara aldrig lösenord eller nycklar i repon eller i chatten.

## Inga kostnader
- Allt ska vara gratis. Välj alltid gratisalternativ och lägg aldrig till något som kan kosta (betalda API-nycklar, betalplaner, betalkort) utan att fråga först.
- Använd inte GitHub Actions i privata repon för saker som körs ofta eller schemalagt, eftersom gratiskvoten tar slut och GitHub då stoppar körningarna. Använd gratis alternativ, t.ex. Cloudflare Workers Builds för uppladdning eller ett publikt repo om innehållet inte är hemligt.
- Finns det redan schemalagda GitHub Actions i ett privat repo: föreslå att flytta eller glesa ut dem.

## Git
- Mina egna repon: jobba direkt i main och pusha. Ingen pull request om jag inte ber om det.
- Lagets repon (LiU Formula Student) eller repon där andra jobbar: jobba i en egen branch och fråga innan något går in i main.
- Commit-meddelanden på svenska som säger vad som ändrats och varför.

## Mappar och filer
- Håll ordning: tydlig mappstruktur, och en README som säger vad projektet är och hur man kör eller sätter upp det.
- Tillfälliga filer och testfiler i scratchpad, aldrig i repot.
- Det som bara gäller ett visst repo skrivs i repots egen CLAUDE.md, inte här.

## Optimera arbetsflödet
- Kör oberoende saker parallellt och använd subagenter för stora genomläsningar.
- Återanvänd det som redan finns innan du bygger nytt.
- Ser du något som kan automatiseras eller förenklas för mig: föreslå det kort i slutet av svaret.

## Om de här instruktionerna
- De finns på ett ställe: repot gabrielkorkis-afk/claude-instruktioner, filen CLAUDE.md. Vill jag ändra något här ändras det där, och nästa chatt hämtar den nya versionen av sig själv.
