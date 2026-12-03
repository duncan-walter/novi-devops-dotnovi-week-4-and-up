# Opdracht

Neem onderstaande tabel over in `docs/azure-deployment.md` en vul de tabel met de roltoewijzingen die jij hebt
ingericht. Beschrijf per roltoewijzing waarvoor deze nodig is, op welke Azure-resource de rol geldt en waarom je voor
deze rechten en scope hebt gekozen. Voeg indien nodig rijen toe.

| Identiteit                                    | Doel | Azure-rol | Scope | Waarom is deze rol nodig? |
|-----------------------------------------------|------|-----------|-------|---------------------------|
| `id-github-dotnovi`                           | ...  | ...       | ...   | ...                       |
| `id-github-dotnovi`                           | ...  | ...       | ...   | ...                       |
| System-assigned identity van `ca-dotnovi-lab` | ...  | ...       | ...   | ...                       |

# Uitwerking

| Identiteit                              | Doel                                                                                                                                                      | Azure-rol                  | Scope                                | Waarom is deze rol nodig?                                                                                                                                                 |
|-----------------------------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------|----------------------------|--------------------------------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `mid-github-novi`                       | Toestaan dat GitHub Actions tijdens deployments Docker images naar de private Azure Container Registry mag publishen.                                     | AcrPush                    | `acrnovi` (Azure Container Registry) | Om het publiceren van Docker images toe te staan.                                                                                                                         |
| `mid-github-novi`                       | Toestaan dat GitHub Actions tijdens deployments de Container App mag updaten, waardoor de nieuwe Docker image ingestelt kan worden tijdens de deployment. | Container Apps Contributer | `rg-novi` (Resource Group)           | Om het updaten van Container Apps binnen de resource group toe te staan.                                                                                                  |
| System-assigned identity van `cae-novi` | Toestaan dat de Container App Environment Docker images uit de private Azure Container Registry kan ophalen.                                              | AcrPull                    | `acrnovi` (Azure Container Registry) | Om er voor te zorgen dat `cae-novi` de ingestelde Docker images uit `acrnovi` kan ophalen waardoor `ca-dotnovi` de nieuwse versie van de applicatie gedeployt kan worden. |