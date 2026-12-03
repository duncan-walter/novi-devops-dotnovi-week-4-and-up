# Opdracht 4.1

`/health/ready` kan HTTP 503 teruggeven omdat PostgreSQL nog ontbreekt. Gebruik dit endpoint in deze ronde niet als
verplichte readinessprobe. Leg in één zin uit waarom dat geen mislukte containerdeployment hoeft te betekenen en voeg
dit toe aan `docs/azure-deployment.md`.

# Uitwerking

Ik heb `/health/ready` niet ingesteld als readinessprobe (ook niet tegengekomen).

Het feit dat de HTTP 503 response `/health/ready` niet voor een falende deployment zorgt, is omdat de applicatie een ontbrekende verbinding netjes afhandelt waardoor de build en run slagen, waardoor de container gewoon kan starten zonder te crashen.

# Opdracht 4.2

Maak een kleine zichtbare wijziging die geen database nodig heeft. Commit en push die naar de deploymentbranch.
Controleer opnieuw de hele keten. Leg beide deployments vast in je documentatie:

| Controle           | Deployment 1  | Deployment 2         |
|--------------------|---------------|----------------------|
| Commit-SHA         | Volledige SHA | Andere volledige SHA |
| Image-tag in ACR   | Dezelfde SHA  | Dezelfde SHA         |
| `/version`         | Dezelfde SHA  | Dezelfde SHA         |
| GitHub Actions-run | Link          | Link                 |

Voeg bewijs toe van de actieve image/revisie en de geslaagde `/health/live`-controle. Twee screenshots zonder koppeling
met de commit zijn onvoldoende.

# Uitwerking

| Controle           | Deployment 1                                                                                                                                                   | Deployment 2                                                                                                                                                   |
|--------------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Commit-SHA         | [def3073b6abb2490e5eb4dcf71a993a9f85a70ed](https://github.com/duncan-walter/novi-devops-dotnovi-week-4-and-up/commit/def3073b6abb2490e5eb4dcf71a993a9f85a70ed) | [9cf6143e00a2f8bb4d3264fe18712a6bcb8dc75c](https://github.com/duncan-walter/novi-devops-dotnovi-week-4-and-up/commit/9cf6143e00a2f8bb4d3264fe18712a6bcb8dc75c) |
| Image-tag in ACR   | ![proof](acr-image-tag-def3073b6abb2490e5eb4dcf71a993a9f85a70ed.png)                                                                                           | ![proof](acr-image-tag-9cf6143e00a2f8bb4d3264fe18712a6bcb8dc75c.png)                                                                                           |
| `/version`         | `{"name":"dotNOVI","version":"1.0.0","commit":"def3073b6abb2490e5eb4dcf71a993a9f85a70ed"}`                                                                     | `{"name":"dotNOVI","version":"1.0.0","commit":"9cf6143e00a2f8bb4d3264fe18712a6bcb8dc75c"}`                                                                     |
| GitHub Actions-run | [Link naar GitHub Actions-run](https://github.com/duncan-walter/novi-devops-dotnovi-week-4-and-up/actions/runs/47088414012)                                    | [Link naar GitHub Actions-run](https://github.com/duncan-walter/novi-devops-dotnovi-week-4-and-up/actions/runs/47103566694)                                    |