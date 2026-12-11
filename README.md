# Claude-instruktioner

Ett ställe för hur Claude ska jobba med mig: hur svaren ska se ut, hur saker ska byggas, git, mappar och arbetsflöde.

- **Instruktionerna** står i [`CLAUDE.md`](CLAUDE.md). Vill du ändra något, ändra där (eller be Claude göra det).
- **Varje ny chatt i Claude Code på webben hämtar filen själv** när den startar (via startskriptet i molnmiljön **Default**). Ändrar du något här gäller det från nästa chatt. Inget mer behöver göras.
- **Synken** kopierar dessutom in texten överst i `CLAUDE.md` i alla dina egna repon, så att den finns med även i chattar på din egen dator och i andra molnmiljöer. Den körs när filen ändras, varje natt och när du trycker **Actions → Synka instruktioner till alla repon → Run workflow**.
- I varje repo ligger texten mellan två markeringar. Allt annat i repots `CLAUDE.md` lämnas orört. Arkiverade repon, forkar och lagets repon rörs inte.

## Sätt upp (en gång, ca 3 minuter)

1. Skapa en nyckel på GitHub:
   - Tryck på **din profilbild uppe till höger → Settings**.
   - Längst ner i vänstermenyn: **Developer settings → Personal access tokens → Fine-grained tokens**.
   - Tryck **Generate new token** och fyll i:
     - **Token name:** `Synka Claude-instruktioner`
     - **Resource owner:** ditt eget konto (gabrielkorkis-afk)
     - **Expiration:** välj den längsta tiden som går. GitHub mejlar innan den går ut.
     - **Repository access:** **All repositories**
     - **Permissions:** tryck **Add permissions**, välj **Contents** och sätt den till **Read and write**. Metadata (Read-only) kommer med automatiskt.
   - Tryck **Generate token** längst ner.
   - **Kopiera nyckeln direkt.** Den börjar med `github_pat_` och visas bara en gång.
2. Lägg in den i det här repot: **Settings → Secrets and variables → Actions**. Stanna på fliken **Secrets** (inte Variables) och tryck på den gröna knappen **New repository secret** (inte Environment secret).
   - Name: `SYNC_TOKEN`
   - Secret: klistra in nyckeln från steg 1
   - Tryck **Add secret**
3. **Actions → Synka instruktioner till alla repon → Run workflow.**

