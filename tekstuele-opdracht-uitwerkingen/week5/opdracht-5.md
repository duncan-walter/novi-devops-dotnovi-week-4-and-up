# Opdracht 5.1

Toon aan dat falende CI publicatie blokkeert. Voeg een link toe in jouw documentatie naar de mislukte workflowrun, samen
met een korte toelichting waaruit blijkt dat publicatie en deployment zijn geblokkeerd.

# Uitwerking

[Link naar de falende workflow run nadat de fout is geïntroduceerd.](https://github.com/duncan-walter/novi-devops-dotnovi-week-4-and-up/actions/runs/47108476970)

Tijdens deze workflow run heeft geen deployment plaatsgevonden omdat de `Run tests` step faalt tijdens de
`Test and lint` job, waardoor de job faalt. Doordat de `Test and lint` job faalt, wordt de `Build, Publish and Deploy`
job overgeslagen, waardoor de deployment niet wordt uitgevoerd. Dit komt doordat de `Build, Publish and Deploy` job
afhankelijk is gemaakt van de `Test and lint` job d.m.v. `needs: test-and-lint`.

# Opdracht 5.2

Beantwoord de volgende vragen:

- Welke informatie vertelt de revisiestatus je over de deployment, en wat kun je hieruit niet afleiden?
- Hoe kun je met behulp van de logs onderscheid maken tussen een probleem in de applicatie en een probleem met de
  Azure-infrastructuur of containerconfiguratie?
- Welke aanvullende controle zou je uitvoeren om vast te stellen dat de applicatie daadwerkelijk beschikbaar is voor
  gebruikers?

Beschrijf je bevindingen aan de hand van de daadwerkelijke revisiestatus en logs uit jouw Azure-omgeving. Onderbouw je
antwoorden met relevante voorbeelden uit de getoonde informatie.

# Uitwerking

De revision status geeft voornamelijk een inzicht over de infrastructuur, of de revision draait of naar 0 replica's is
gedownscaled. Het geeft inzicht in of er **EEN** deployment in onze set-up heeft geleid tot **EEN** draaiende revision
met replica's, niet **WELKE**. Uiteindelijk kan je hier wel achter komen door naar de containers door te klikken, maar
niet direct. Verder worden zaken zoals de URL, time created etc. laten zien, maar die ga ik niet allemaal opnoemen,
bekijk de afbeelding maar eens goed.

**Revision status:**
![proof](revision-status.png)

Met behulp van de Log stream van de Container App kunnen verschillende logs bekeken worden, waaronder System en
Application logs. De System logs vertellen ons iets over de infrastructuur en de provisioning hiervan (terug te zien in
de snaptshot screenshot), terwijl de
Application logs... logs van onze applicatie bevatten. Dat wil zeggen dat runtime errors hier getoond worden (terug te
zien in de snapshot screenshot), of andere
logs, handig als er in de logs van een bepaalde versie gedoken moet worden om wat voor reden dan ook.

Een onderscheid tussen een infrastructuur of applicatie probleem kan dus gemaakt worden door naar de System
(infrastructuur) of Application (applicatie) logs te kijken.

**Log stream snapshot (system):**
![proof](ca-system-log-stream-snapshot.png)

**Log stream snapshot (application):**
![proof](ca-application-log-stream-snapshot.png)

Om te controleren of de applicatie daadwerkelijk beschikbaar is zit er maar 1 ding op, letterlijk de omgeving die
gebruikers gebruiken benaderen om te valideren dat deze beschikbaar is. Alles kan er in Azure Portal goed uitzien,
terwijl gebruikers de URL niet kunnen benaderen of een oude versie zien.

Om te valideren dat de applicatie werkt zouden bijvoorbeeld de `/health/live` en `/health/ready` endpoints van de
gebruikersomgeving kunnen worden aangeroepen vanaf het internet. Geven deze een resultaat? Dan is een versie van de
applicatie in ieder geval beschikbaar.

Daarnaast kan gevalideerd worden of de juiste versie draait. Dit kan gedaan worden door handmatig de laatste deployment
commit SHA te achterhalen in Git, en vervolgens deze te vergelijken met de commit SHA uit het `/version` endpoint van de
gebruikersomgeving over het internet. Dit kan eventueel geautomatiseerd worden op verschillende manieren. Eén manier die
in mij opkomt, is door een stap in de deployment workflow toe te voegen die bijvoorbeeld een aantal minuten blijft
pollen totdat de versie op de gebruikersomgeving wordt gevonden.

# Opdracht 5.3

Kies één scenario: een mislukte ACR-image-pull, een verkeerde target port of een mislukte OIDC-login. Beschrijf op basis
van de officiële documentatie:

1. Welke foutmelding of status je verwacht.
2. Welke informatie je als eerste onderzoekt en waarom.
3. Hoe je de vermoedelijke oorzaak bevestigt.
4. Welke aanpassing het probleem zou oplossen.

# Uitwerkingen

**Gekozen scenario:** een mislukte ACR-image-pull.

Gevonden documentatie:  
https://learn.microsoft.com/en-us/azure/container-apps/troubleshoot-image-pull-failures

1. Ik verwacht aan de hand van de documentatie dat de volgende fouten kunnen voorkomen tijdens een ACR-image-pull:
   1. Verkeerde image naam of tag;
   2. Authenticatie problemen;
   3. Azure Container registry bestaat niet of is niet beschikbaar;
   4. Rate limit overschreden;
   5. Image bestaat niet.
2. Ik zal eerst in Azure Portal naar de Azure Container Registry navigeren om de rechten (Access Control) te controleren of `cae-novi` het AcrPull recht heeft op `acrnovi`. Dit is de meest logische eerste stap omdat een verbinding de eerste stap is. Het hangt overigens wel af wat er precies wordt gelogd in de GitHub Actions workflow run. Afhankelijk van deze resultaten zal ik gericht gaan zoeken.
3. De vermoedelijke oorzaak bevestiging hangt af van de fout. Indien het een authenticatie probleem is (en omdat de image pull van `cae-novi` naar `acrnovi` betreft) moet dus gecontroleerd worden of de System-assigned managed identity van `cae-novi` het AcrPull recht heeft op `acrnovi`.
4. AcrPull recht voor `cae-novi` toevoegen aan `acrnovi`.