# Devops

Travaux pratiques réalisés dans un dépôt commun, dans l’ordre **TP1 Git → TP2 Dockerfile → TP3 Docker Hub → TP4 Docker Compose → TP5 Maven/Azure Pipelines**.

Le dossier local est `HelloGit`. La branche par défaut reste `master`, comme dans le sujet Git. `main` et `master` contiennent le même résultat ; la branche `feature/conteneurs` garde le travail de TP4. La branche de démonstration `firstBranch` est conservée.

| TP | Dossier | État |
|---|---|---|
| TP1 — Git | [TP1- TP-Git](TP1-%20TP-Git) | Terminé : Git/GitHub et Java validés en ligne de commande, sans Eclipse |
| TP2 — Dockerfile | [TP2- TP-Dockerfile](TP2-%20TP-Dockerfile) | Six exercices exécutés et validés |
| TP3 — Docker Hub | [TP3- TP-DockerHub](TP3-%20TP-DockerHub) | Publication et téléchargement validés sous mohcinekh2003 ; vérification en solo, sans binôme |
| TP4 — Docker Compose | [TP4- TP-DockerCompose](TP4-%20TP-DockerCompose) | Exercices et RoomBook validés : santé, volumes, réseaux, trois API et publication Docker Hub |
| TP5 — Pipeline CI/CD Maven/Azure | [TP5- TP-Pipeline-CICD-Maven-Azure](TP5-%20TP-Pipeline-CICD-Maven-Azure) | Partie Maven terminée : neuf tests, JaCoCo et wrapper ; fichiers et guide Azure prêts, application Azure manuelle restante |

## Utiliser le dépôt

```powershell
git clone https://github.com/mohcinekh1/Devops.git
Set-Location Devops
git log --oneline --graph --all
```

Chaque dossier contient ses fichiers, son compte rendu et ses résultats. Les deux commits initiaux de HelloGit sont conservés ; les fichiers de TP1 ont ensuite été classés dans leur dossier.

## Applications de démonstration

Les anciens conteneurs `site`, `api` et `web` sont arrêtés. Pour les relancer : `docker start site api web`.

- Site statique : http://localhost:8082 — conteneur `site`.
- API des salles : http://localhost:3000 — conteneur `api`.
- Page personnalisée : http://localhost:18080 — conteneur `web`.

Le port 8080 était occupé. Les noms des fichiers, images et conteneurs du sujet sont conservés ; seuls les ports hôtes nécessaires ont été adaptés.

## Images disponibles sur Docker Hub

Les trois images sont publiées et ont été retéléchargées puis testées en HTTP 200 le 17 décembre 2026 :

- [mohcinekh2003/monsite:1.0](https://hub.docker.com/r/mohcinekh2003/monsite)
- [mohcinekh2003/monapp:1.1](https://hub.docker.com/r/mohcinekh2003/monapp)
- [mohcinekh2003/nginx-perso:1.0](https://hub.docker.com/r/mohcinekh2003/nginx-perso)

Pour republier avec le compte déjà connecté :

```powershell
Set-Location 'TP3- TP-DockerHub'
.\publier.ps1 -DockerId 'mohcinekh2003'
```

Le script publie `monsite:1.0`, `monapp:1.1` et `nginx-perso:1.0` sous le compte fourni. Faute de binôme, le téléchargement et l’exécution ont été vérifiés en solo. L’échange réel avec un camarade n’a pas été effectué.

## RoomBook — TP4 Docker Compose

```powershell
Set-Location 'TP4- TP-DockerCompose/roombook'
Copy-Item .env.example .env
docker compose up -d --build --wait
curl.exe http://localhost:8000/salles
```

L'application retourne trois salles et un compteur de visites conservé dans Redis. PostgreSQL conserve les données dans un volume nommé. Le proxy nginx est accessible sur [localhost:8000/salles](http://localhost:8000/salles).

Image publiée : [mohcinekh2003/roombook-api:1.0](https://hub.docker.com/r/mohcinekh2003/roombook-api).
Le [compte rendu TP4](TP4-%20TP-DockerCompose/COMPTE_RENDU.md) contient les résultats et les preuves. Le lancement depuis un clone propre a été vérifié en solo sur ce poste ; le test avec un binôme sur une autre machine reste à réaliser.

## TP5 — Maven et Azure DevOps

Les exercices locaux sont terminés et le JAR fonctionne. Le [guide Azure](TP5-%20TP-Pipeline-CICD-Maven-Azure/roombook-api/GUIDE_AZURE_DEVOPS.md) donne les actions à effectuer dans Azure Repos et Azure Pipelines : dépôt `roombook-api`, validation de PR, cache, couverture, artefact `app`, environnement `recette` et approbation.

Les fichiers Azure sont préparés ; les exécutions distantes et les politiques restent à appliquer par l'utilisateur. Le YAML racine de ce projet démarre avec la version minimale et les versions suivantes sont dans son dossier `pipelines/`.
