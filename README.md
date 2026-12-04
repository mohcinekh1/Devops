# Devops

Travaux pratiques réalisés dans un dépôt commun, dans l’ordre **TP1 Git → TP2 Dockerfile → TP3 Docker Hub**.

Le dossier local est `HelloGit`. La branche principale reste `master`, comme dans le sujet, et la branche de démonstration `firstBranch` est conservée.

| TP | Dossier | État |
|---|---|---|
| TP1 — Git | [TP1- TP-Git](TP1-%20TP-Git) | Git/GitHub validés ; projet Java compilé ; manipulations Eclipse à vérifier dans l’IDE |
| TP2 — Dockerfile | [TP2- TP-Dockerfile](TP2-%20TP-Dockerfile) | Six exercices exécutés et validés |
| TP3 — Docker Hub | [TP3- TP-DockerHub](TP3-%20TP-DockerHub) | Exercices locaux validés ; publication et échange en attente de connexion/identifiant |

## Utiliser le dépôt

```powershell
git clone https://github.com/mohcinekh1/Devops.git
Set-Location Devops
git log --oneline --graph --all
```

Chaque dossier contient ses fichiers, son compte rendu et ses résultats. Les deux commits initiaux de HelloGit sont conservés ; les fichiers de TP1 ont ensuite été classés dans leur dossier.

## Applications sur le poste de réalisation

- Site statique : http://localhost:8082 — conteneur `site`.
- API des salles : http://localhost:3000 — conteneur `api`.
- Page personnalisée : http://localhost:18080 — conteneur `web`.

Le port 8080 était occupé. Les noms des fichiers, images et conteneurs du sujet sont conservés ; seuls les ports hôtes nécessaires ont été adaptés.

## Finaliser la publication Docker Hub

Après connexion à son compte réel :

```powershell
Set-Location 'TP3- TP-DockerHub'
.\publier.ps1 -DockerId 'TON_IDENTIFIANT'
```

Le script publie `monsite:1.0`, `monapp:1.1` et `nginx-perso:1.0` sous le compte fourni. L’identifiant Docker Hub du camarade est aussi nécessaire pour l’exercice 19. Le compte GitHub n’est pas supposé identique au compte Docker Hub.
