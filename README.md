# Claude-instruktioner

Ett ställe för hur Claude ska jobba med mig: hur svaren ska se ut, hur saker ska byggas, git, mappar och arbetsflöde.

- **Instruktionerna** står i [`CLAUDE.md`](CLAUDE.md). Vill du ändra något, ändra där (eller be Claude göra det).
- **Synken** kopierar in dem överst i `CLAUDE.md` i alla dina egna repon. Det händer direkt när filen ändras, varje natt (så att nya repon också får dem) och när du trycker **Actions → Synka instruktioner till alla repon → Run workflow**.
- I varje repo ligger texten mellan två markeringar. Allt annat i repots `CLAUDE.md` (det som bara gäller det repot) lämnas orört.
- Arkiverade repon, forkar och lagets repon (som ägs av LiU Formula Student) rörs inte.

## Sätt upp (en gång, ca 3 minuter)

1. Skapa en nyckel: GitHub → **Settings → Developer settings → Personal access tokens → Fine-grained tokens → Generate new token**.
   - Repository access: **All repositories**
   - Permissions → Repository permissions → **Contents: Read and write** (Metadata: Read-only följer med)
   - Utgångsdatum: så långt som möjligt. GitHub mejlar innan den går ut.
2. Lägg in den i det här repot: **Settings → Secrets and variables → Actions**. Stanna på fliken **Secrets** (inte Variables) och tryck på den gröna knappen **New repository secret** (inte Environment secret).
   - Name: `SYNC_TOKEN`
   - Secret: klistra in nyckeln från steg 1
   - Tryck **Add secret**
3. **Actions → Synka instruktioner till alla repon → Run workflow.**

## Molnchattar utan repo

Chattar i Claude Code på webben får samma text via startskriptet i molnmiljön **Default**, som skriver den till `~/.claude/CLAUDE.md`. Ändras `CLAUDE.md` här ska startskriptet uppdateras också.
