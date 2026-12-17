# TP4 — Docker Compose

Exercices du sujet `TP_Docker_Compose.pdf`, puis synthese RoomBook, dans le depot commun Devops.
Les services et dossiers conservent les noms du sujet. Les ports publies sont lies a `127.0.0.1` pour les essais sur ce poste.

| Dossier | Exercices | Contenu |
|---|---|---|
| `ex1` | 1 | Premier service nginx |
| `ex2` | 2 | Bind mount, cycle de vie et changement de port |
| `ex3` | 3, 4, 5 | PostgreSQL, Adminer, volumes et variables |
| `ex6` | 6, 7, 8 | Compteur Flask/Redis, sante, redemarrage et proxy |
| `roombook` | 10 | Synthese complete avec PostgreSQL, Redis, API et nginx |

L'exercice 9 est absent du PDF fourni. Les exercices 4 et 5 se font dans ex3 ; les exercices 7 et 8 font evoluer ex6.

## Exercice 1

Depuis `ex1` :

```powershell
docker compose up -d
docker compose ps
docker compose logs web
docker compose down
```

Le site nginx utilise le port 8080.

## Exercice 2

Le dossier `site` est monte en lecture seule dans nginx. Son contenu peut etre modifie depuis le poste sans recreer le conteneur.
La version finale publie le port 8081. Modifier un port puis relancer `docker compose up -d` recree le conteneur ; relancer sans changement conserve son identifiant.

```powershell
docker compose config
docker compose pull
docker compose up -d
docker compose top
docker compose stop
docker compose start
docker compose restart web
docker compose down
```

## Exercices 3 a 5

Depuis `ex3`, copier `.env.example` vers `.env`. Les valeurs de l'exemple sont factices ; les mots de passe reels de la realisation restent seulement dans `.env`, ignore par Git.

- `compose.sans-volume.yaml` conserve la variante initiale sans volume nomme.
- `compose.volume.yaml` ajoute `pgdata`.
- `compose.yaml` est la version finale avec variables du `.env`.
- `init.sql` contient les deux salles du sujet et la requete de verification.

```powershell
Copy-Item .env.example .env
docker compose up -d
do { Start-Sleep -Seconds 1; docker compose exec -T db pg_isready -U etudiant -d salles } while ($LASTEXITCODE -ne 0)
Get-Content init.sql | docker compose exec -T db psql -v ON_ERROR_STOP=1 -U etudiant -d salles
docker compose exec db psql -U etudiant -d salles -c "SELECT * FROM salles;"
docker compose down
```

Adminer est sur http://localhost:8080. Choisir PostgreSQL, serveur `db`, utilisateur et base du `.env`.
Le SQL a ete execute par le formulaire Adminer, puis verifie avec `psql`. La commande `Get-Content` ci-dessus permet de reproduire la creation des tables en ligne de commande.

Avec l'image postgres:16, un volume anonyme peut exister meme sans volume declare : le nouveau conteneur ne le reutilise pas automatiquement apres `down`/`up`.
Le volume nomme `pgdata` est, lui, retrouve par Compose. `down -v` le supprime.
Sans ADMINER_PORT dans `.env`, `${ADMINER_PORT:-8080}` utilise 8080.

## Exercices 6 a 8

Depuis `ex6` :

```powershell
docker compose -f compose.simple.yaml up -d --build
curl.exe http://localhost:5000
docker compose -f compose.simple.yaml down
docker compose -f compose.sante.yaml up -d --build --wait
docker compose up -d --wait
curl.exe http://localhost:8000
docker compose down -v
```

Les fichiers ne se superposent pas : chaque variante est un fichier Compose complet.
La variante finale ajoute les reseaux frontend et backend, puis retire le port publie de l'API.
Le proxy joint l'API mais ne resout pas `cache`.

Pour provoquer la fin du processus API dans l'image minimale :

```powershell
docker compose -f compose.sante.yaml exec api sh -c 'kill -TERM 1'
```

La politique `unless-stopped` redemarre ce conteneur. Un `docker compose stop` reste un arret volontaire et ne provoque pas cette relance.
L'espace accidentel avant `-c` dans le controle de sante du PDF a ete corrige.

## Exercice 10 — RoomBook

Voir [roombook/README.md](roombook/README.md) pour les trois commandes de lancement, les profils et la mise a l'echelle.
Les fichiers applicatifs reprennent le code fourni ; le Dockerfile et Compose implementent l'infrastructure demandee.
L'image est `${DOCKERHUB_USER}/roombook-api:1.0` et le compte de realisation est `mohcinekh2003`.

Le travail est effectue sur `feature/conteneurs`, puis fusionne dans `main`. La branche historique `master` est conservee et avance sur le meme resultat.
Sans binome, le partage est verifie a partir d'un clone Git propre et d'un projet Compose isole sur le meme poste ; cela ne constitue pas un test sur une seconde machine.

Les observations et preuves sont dans [COMPTE_RENDU.md](COMPTE_RENDU.md) et [resultats](resultats).
