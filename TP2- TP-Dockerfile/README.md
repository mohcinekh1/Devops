# TP2 — TP-Dockerfile

Les six exercices du sujet ont été exécutés et validés. Les noms des fichiers, images et conteneurs du TP sont conservés. L’exercice 5 utilise le dossier `ex4`, comme dans le sujet.

| Exercice | Fichiers | Validation |
|---|---|---|
| 1 | `ex1/Dockerfile`, `site/index.html` | Site nginx avec et sans ligne EXPOSE |
| 2 | `ex2/Dockerfile.cmd`, `.entry`, `.shell`, `.exec` | Remplacement de CMD, arguments d’ENTRYPOINT, processus et arrêt |
| 3 | `ex3/Dockerfile` | ARG à la construction, ENV à l’exécution |
| 4 | `ex4/Dockerfile.lent`, `Dockerfile` | Cache npm conservé avec le bon ordre |
| 5 | `ex4/.dockerignore` | Exclusion de `.env`, des logs et des dépendances Windows |
| 6 | `ex6/Dockerfile.gros`, `.leger` | Comparaison Python et réduction de l’image curl |

Les mesures et observations sont dans [COMPTE_RENDU.md](COMPTE_RENDU.md). Les commandes ci-dessous sont pour PowerShell, dans le dossier de l’exercice. `site` et `api` sont déjà en cours d’exécution sur la machine de réalisation ; arrêter le conteneur correspondant avant de le recréer.

## Exercice 1 — Site statique

```powershell
Set-Location 'ex1'
docker build -t monsite:1.0 .
docker run -d --name site -p 127.0.0.1:8082:80 monsite:1.0
docker image inspect --format '{{json .Config}}' monsite:1.0
docker history monsite:1.0
```

Ouvrir http://localhost:8082. Le port 8080 du sujet était occupé ; le site utilise 8082 pour coexister avec le TP3.

Pour la comparaison, arrêter et supprimer `site`, construire `Dockerfile.sans-expose` avec `docker build -f Dockerfile.sans-expose -t monsite:sans-expose .`, puis lancer cette image avec le même `-p`. Le site reste accessible. nginx hérite de CMD et ENTRYPOINT de l’image parente ; EXPOSE ne publie pas de port.

## Exercice 2 — CMD et ENTRYPOINT

```powershell
docker build -t salut:cmd -f Dockerfile.cmd .
docker run --rm salut:cmd
docker run --rm salut:cmd date
docker build -t salut:entry -f Dockerfile.entry .
docker run --rm salut:entry
docker run --rm salut:entry les ingenieurs

docker build -t ping:shell -f Dockerfile.shell .
docker build -t ping:exec -f Dockerfile.exec .
docker run -d --name p1 ping:shell
docker run -d --name p2 ping:exec
docker exec p1 ps
docker exec p2 ps
Measure-Command { docker stop p1 }
Measure-Command { docker stop p2 }
docker rm p1 p2
```

`Dockerfile.exec` et la création de `p2` complètent la comparaison annoncée mais incomplète dans le PDF.

## Exercice 3 — ARG et ENV

```powershell
docker build -t params:1 .
docker run --rm params:1
docker build -t params:2 --build-arg ALPINE_VERSION=3.19 --build-arg BUILD_DATE=2026-12-04 .
docker run --rm params:2
docker run --rm -e APP_ENV=recette params:2
docker run --rm params:2 env
```

## Exercice 4 — Cache

```powershell
docker build -t api:lent -f Dockerfile.lent .
# Modifier le message dans server.js avant de mesurer la reconstruction.
Measure-Command { docker build --progress=plain -t api:lent -f Dockerfile.lent . }
docker build -t api:rapide .
# Modifier à nouveau seulement server.js.
Measure-Command { docker build --progress=plain -t api:rapide . }
docker run -d --name api -p 127.0.0.1:3000:3000 api:rapide
```

Ouvrir http://localhost:3000. Le Dockerfile rapide copie d’abord les manifestes, installe les dépendances, puis copie le code.

## Exercice 5 — .dockerignore, toujours dans ex4

Le dépôt contient la version finale de `.dockerignore`. Pour reproduire l’état sans exclusion, la renommer temporairement, puis la restaurer :

```powershell
npm install
New-Item -ItemType Directory -Path logs -Force
'debug' | Set-Content -Encoding utf8 logs/app.log
'DB_PASSWORD=secret123' | Set-Content -Encoding utf8 .env
Rename-Item -LiteralPath '.dockerignore' -NewName '.dockerignore.sauvegarde'
docker build --no-cache --progress=plain -t api:ctx .
docker run --rm api:ctx ls -a /app
Rename-Item -LiteralPath '.dockerignore.sauvegarde' -NewName '.dockerignore'
docker build --no-cache --progress=plain -t api:ctx-ignore .
docker run --rm api:ctx-ignore ls -a /app
```

`secret123` est uniquement la valeur fictive du sujet. L’image destinée à TP3 est `api:rapide`, reconstruite avec le fichier d’exclusion, et non l’image de démonstration `api:ctx`.

## Exercice 6 — Tailles

```powershell
docker pull python:3.12
docker pull python:3.12-slim
docker pull python:3.12-alpine
docker images python
docker build -t curl:gros -f Dockerfile.gros .
docker build -t curl:leger -f Dockerfile.leger .
docker images curl
docker history curl:gros
docker history curl:leger
```

Le regroupement de l’installation et du nettoyage dans le même RUN évite de conserver les index apt dans une couche précédente.
