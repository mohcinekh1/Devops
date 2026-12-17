# RoomBook

API de salles avec PostgreSQL, Redis et nginx. Depuis ce dossier, avec Docker Compose installe :

```powershell
Copy-Item .env.example .env
docker compose up -d --build --wait
curl.exe http://localhost:8000/salles
```

`.env.example` contient des valeurs factices pour le TP. Le fichier `.env` local reste ignore par Git.

## Architecture

- `proxy` publie le port 8000 sur le poste et appartient au reseau frontend.
- `api` appartient a frontend et backend ; elle n'a aucun port publie.
- `db` et `cache` appartiennent uniquement a backend, distinct de frontend.
- `pgdata` conserve les salles ; `redisdata` conserve le compteur avec AOF.
- Les quatre services principaux ont un controle de sante.

## Commandes du TP

```powershell
docker compose ps
docker compose --profile outils up -d --wait
docker compose up -d --scale api=3 --wait
docker compose restart proxy
docker compose build
docker compose push api
docker compose down
```

Adminer : http://localhost:8080, systeme PostgreSQL, serveur `db`, identifiants du fichier `.env`, base `salles`.
Le profil `outils` active Adminer ; il reste absent du demarrage normal.

L'image de l'API porte le nom `${DOCKERHUB_USER}/roombook-api:1.0`.
Les dependances applicatives sont celles fournies dans le sujet. La base Python est fixee par son digest.

`docker compose down` conserve les volumes. `docker compose down -v` efface les donnees de ce projet de TP.
