# Ordlista: Gabbes vardagsord → det ett proffs menar

Läses in i varje chatt via CLAUDE.md. Används för att tolka Gabbes frågor som ett proffs inom området. Det som bara gäller ett visst repo (beslutade processer, exakta mått) står i repots egen CLAUDE.md och går före allt här.

## Hur Gabbe skriver (från tidigare chattar)
- Svensk grammatik med engelska fackord (mould, layup, asm, frontend). Lagets förkortningar utan förklaring (FW/RW = fram-/bakvinge, SA = side aero, FC = front corners, RWEP = RW endplate, L/R = vänster/höger; övriga står i ER27-repots CLAUDE.md – gissa inte).
- Stavfel, och diktering från mobilen ger felhörda ord ("tst" = två st, "lyckor" = luckor, "tiore" = teori, "SAD" = osäkert, tolka efter sammanhanget).
- "Detta", "dem", "som det är nu" syftar på det senaste i chatten eller i repot. "1 och 3" = punkterna i ditt förra svar.
- Avgränsningen kommer ofta efteråt ("rör bara line-delarna"). Läs den som en hård gräns.
- Vad som räknas som klart sägs nästan aldrig. Fyll i det som ett proffs skulle göra och skriv det på raden **Tolkat som:**.

## Vardagsord som går igen
| Gabbe säger | Menar oftast |
|---|---|
| fixa | rätta eller bygga, med snäv avgränsning |
| snygg, snyggare, visa upp | presentationsklar och i befintligt designsystem (publicera bara om jag ber om det) |
| tydlig, tydligare | svaret först, numrerade steg, ja/nej och marginal |
| stämmer det?, är du säker | kontrollera mot källan (CATIA, repot, lagret, databladet) |
| räcker det | kapacitetskontroll med marginal (MDF-lager, rullängd, ugn, tid) |
| ha koll på | spårbarhet: logg, status per del, översikt |
| med lite höft | grov uppskattning: yta × rimlig faktor, säg faktorn |
| bättre, förbättra, fler saker | oklart mått: välj det troligaste (vikt, tid, downforce, tydlighet) och säg vilket |
| sätta ihop (formar) | formhalvor som passar ihop: gemensam parting line och släppriktning |
| speglat | L/R-spegling av del eller form |
| luckor | urtag som kräver ply drops/förstärkning runt kanten |
| klar | godkänd för tillverkning, eller klar att lämna in |
| en app | installerbar app; säg vilken plattform du valt |
| superkort | en till två rader |
| inget automatiskt | planeras inte automatiskt, men får göras för hand |

## Gabbes områden (var frågan oftast hör hemma)
| Område | Repo | Rätt roll |
|---|---|---|
| ER27 aero-produktion: MDF-formar, CATIA, layup, härdning, produktionsappen, aero design-appen | ER27-aero-production | `kompositingenjor` |
| Aero-verktyg: panelmetod, viskös koppling, VLM, optimering, rans2d/rans3d | aero-lowfi-tools (delas av flera: egen branch, aldrig main) | `cfd-ingenjor` |
| Lagets CFD: NSC-pipelinen (Fluent, Slurm, yaw-svep), `.liufs`-viewern | LiUFS-Aerodynamics-CFD, LiUFS-AeroCFD (lagets: egen branch) | `cfd-ingenjor` |
| Lagets skript: bromstryck, banradier, Matlab | LiU-Formula-Student-Scripts (lagets: egen branch) | – |
| Skola: TMKT39 Maskinelement, TSRT19 Reglerteknik, TMKM22 Materialval, TPPE91, TMMS21 Mekatronik, kandidatarbete | skola | – |
| Jarvis/Alfred: dashboard, morgonbrief, ekonomi, träning | jarvis | `ui-designer` |
| CV, personligt brev, portfolio, sommarjobb | privat, portfolio | `skribent` |
| Hur Claude jobbar | claude-instruktioner | – |

## Komposit och formar
| Gabbe säger | Proffset menar |
|---|---|
| formen, moulden | MDF-formhalva: **P side / S side** (aldrig "över/under" för vingelement) |
| delningen, där formen delas | parting line (silhuetten runt LE-nosen, inte aero-P/S) |
| släppvinkel, så den släpper | draft (tumregel 1–3°, lagets värde står i repot), inga undercuts |
| lägga kolet, laminera | layup enligt plybok (ply book), fiberriktning 0/±45/90 |
| kitet, skära bitarna | kitting: nesting/cut plan av prepreg (DT806) i KMAT-rummet |
| påsen, vakuumet | envelope bag, release film, breather; läcktest (mbar-fall över tid) |
| dog meat | tätningstejp (tacky tape, sealant tape) som tätar och stänger vakuumpåsen |
| baka, ugnen | härdcykel: ramp °C/min, hålltid och temperatur (enligt materialets datablad och repots beslut) |
| torrt, torra fläckar | dry spots/porositet: hartssvält, kondens, vakuumläcka |
| bubblor, luft mellan lagren | voids, delaminering |
| ytan blir ful | ytfinish: print-through, pinholes, släppmedelsrester |
| släpper inte | release failure: släppmedel (Marbocote, antal lager), formytans tätning |
| kärnan | core/insert, "plies folded over the core" |
| klippa kanten | trim längs cut line |
| montera, sätta på bilen | test fit och assembly per system, prio 1 = gör bilen laglig |
| fräsyta, fräsdjup | max fräsdjup i Z och blockhöjd |
| hur många skivor | MDF-stack (12/16/19/22 mm), fräsdjup, blockhöjd, cut plan per skiva |
| hur mycket kolfiber | materialåtgång: plyarea per del × antal lager + spill |
| consumables | förbrukning: breather, release film, påsfilm, tejp; yta × faktor |

## Aero och CFD
| Gabbe säger | Proffset menar |
|---|---|
| mer downforce, bättre vinge | öka −CL·A (m²; downforce = ½ρv²·(−CL)·A) med begränsat drag; ofta L/D eller aero balance |
| vinkeln | anfallsvinkel (AoA), flap-vinkel, eller pitch/yaw – säg vilken |
| höjden | markfrigång/ride height (ground effect) |
| det släpper, flödet lossnar | avlösning (separation), stall på flap |
| kör en simulering | RANS (k-ω SST) eller panelmetod/VLM – välj nivå efter frågan |
| svep | parameterstudie: en variabel i taget mot ett validerat grundfall |
| konvergerar inte, spårar ur | residualer planar inte ut, krafterna oscillerar → nät, relaxation, steady vs transient |
| nätet | mesh: y+, cellantal, nätoberoende (mesh study) |
| hur bilen ser vingen | onset flow: lokal hastighet och flödesvinkel per spannstation |
| jämför med CFD | jämförelse mot baseline-körning (validering = mot mätdata: vindtunnel, bana) |

## Appar, hemsidor och verktyg
| Gabbe säger | Proffset menar |
|---|---|
| gör den snyggare | visuell hierarki, typografi, spacing, kontrast – i befintligt designsystem |
| det funkar inte | förväntat vs faktiskt beteende, hur det återskapas, när det senast fungerade |
| uppdateras inte | state/cache: ändringen syns först efter omladdning |
| automatiskt | schemalagt jobb vs knapp vs beräknas vid öppning – välj gratis |
| lägg ut den, publicera | deploy: artefakt på claude.ai, Cloudflare, GitHub Pages |
| sparas inte | persistens: vilken databas (artefakt-DB, D1, localStorage) |
| funkar på mobilen | responsiv layout, touch-ytor, PWA |

## Skola
| Gabbe säger | Proffset menar |
|---|---|
| plugga till tentan | gamla tentor per ämne, lösningsgång steg för steg, formelblad |
| förstå X | härledning + fysikalisk tolkning + ett räknat exempel |
| kolla min lösning | granska mot facit/metod, peka ut första felet |

## Texter, jobb och mejl
| Gabbe säger | Proffset menar |
|---|---|
| skriv ett mejl | mottagare, syfte, vad mottagaren ska göra (call to action), ton, längd |
| fixa CV:t | anpassa mot annonsen: nyckelord, mätbara resultat, ATS-vänligt |
| sponsor | sponsorförfrågan: motprestation (exponering), konkret behov (mängd, artikel) |
