# Compte rendu — TP4 Docker Compose

Réalisation et vérifications : 17 décembre 2026. Dépôt : [mohcinekh1/Devops](https://github.com/mohcinekh1/Devops).
Environnement : Docker Engine 29.6.1, Docker Compose v5.1.4, conteneurs Linux sous Docker Desktop, commandes lancées depuis PowerShell.
Les noms du sujet sont conservés. Les ports hôtes sont liés à `127.0.0.1` pour l'utilisation locale.
Le PDF ne contient pas d'exercice 9.

## Résultats des exercices

| Exercice | Manipulation et observation | Résultat |
|---|---|---|
| 1 | `up -d`, `ps`, `logs`, page nginx sur 8080, puis `down` | Validé |
| 2 | Modification de `site/index.html` visible sans redémarrage grâce au bind mount ; passage à 8081 recrée le conteneur ; un nouvel `up` sans changement garde son identifiant | Validé |
| 3 | PostgreSQL 16 et Adminer ; création de `salles` et insertion de Amphi A (200), Salle 12 (40) par le formulaire SQL Adminer ; contrôle avec `psql` | Validé |
| 4 | Sans volume nommé, `down` puis `up` donne une base sans table ; avec `pgdata`, les deux lignes persistent ; `down -v` réinitialise les données | Validé |
| 5 | Variables lues depuis `.env`, port Adminer par défaut 8080, fichier réel ignoré par Git ; nouveau mot de passe testé après création d'un volume neuf | Validé |
| 6 | Flask/Redis, compteur croissant ; `up` seul garde l'ancien code, `up --build` prend la modification ; couches de dépendances réutilisées ; sans volume Redis, compteur réinitialisé après `down/up` | Validé |
| 7 | API et cache sains, démarrage de l'API après Redis sain ; arrêt du PID 1 depuis le conteneur, puis relance automatique par `unless-stopped` | Validé |
| 8 | nginx sur 8000, API sans port hôte ; proxy vers `/sante` réussi, résolution de `cache` depuis le proxy refusée | Validé |

### Commandes et explications

`up -d` crée ou réconcilie les services ; `stop` les arrête en gardant les conteneurs ; `start` les relance ; `restart` les redémarre sans reconstruire les images. `down` supprime les conteneurs et réseaux du projet ; `down -v` supprime aussi ses volumes.

`config` vérifie la configuration et remplace les variables. `pull` télécharge les images. `ps`, `logs`, `top` et `exec` permettent respectivement d'observer les services, leurs journaux, leurs processus et d'exécuter une commande dans un service.

Un bind mount permet au conteneur de lire directement les fichiers du poste : la page change sans reconstruction. Le code copié avec `COPY` dans l'image exige une reconstruction. Les dépendances sont copiées et installées avant le code pour conserver le cache de construction quand seul le code change.

Avec `postgres:16`, l'image peut créer un volume anonyme même sans déclaration Compose. Après `down/up`, le nouveau conteneur ne le retrouve pas automatiquement. Le volume nommé `pgdata` a un nom stable et est réutilisé. Le mot de passe d'initialisation PostgreSQL n'est appliqué que lors de la création de la base : modifier `.env` seul ne change pas celui d'une base existante.

`depends_on` simple donne un ordre de démarrage. La condition `service_healthy` attend en plus la réussite du contrôle de santé. Un état `unhealthy` ne provoque pas à lui seul un redémarrage ; le test de redémarrage a réellement terminé le processus principal de l'API. Un arrêt volontaire avec `docker compose stop` reste un arrêt volontaire.

## Exercice 10 — RoomBook

Le [README de RoomBook](roombook/README.md) donne les trois commandes de lancement. Les sources Flask, SQL et nginx reprennent les fichiers fournis dans le sujet.

| Critère | Preuve obtenue |
|---|---|
| Dockerfile | Base Python 3.12 slim fixée par digest, dépendances avant le code, installation sans cache pip, labels auteur/version, port 5000 et lancement Gunicorn sous forme exec |
| Utilisateur | UID réel de l'API : `10001` ; aucun lancement en root |
| Hadolint | Sortie sans remarque et code de retour 0 sur le Dockerfile final |
| Services | `proxy`, `api`, `db`, `cache` tous `healthy` |
| Données initiales | Amphi A : 200 ; Salle 12 : 40 ; Labo Info 3 : 30 |
| Réseaux | Proxy sur frontend ; API sur frontend/backend ; db et cache sur backend ; proxy incapable de résoudre `db` |
| Ports | Seul le proxy publie 8000 dans la configuration normale ; API, PostgreSQL et Redis ne publient aucun port hôte ; connexion sur 5000 refusée |
| PostgreSQL persistant | Capacité de Salle 12 changée à 41 avant `down` : encore 41 après `up`, puis remise à 40 |
| Redis persistant | Compteur avant `down` : 20 ; premier appel après `up` : 21 |
| Mise à l'échelle | Trois API observées sur quinze appels ; visites partagées consécutives de 22 à 36 |
| Profil `outils` | Adminer accessible en HTTP 200 sur 8080, uniquement quand le profil est activé |
| Publication | Image `mohcinekh2003/roombook-api:1.0` publiée, manifeste distant vérifié |
| Partage | Clone GitHub propre, `.env` créé depuis l'exemple, images téléchargées avec `--pull always --no-build`, quatre services sains et trois salles retournées |

Conteneurs API observés pendant le test de répartition : `5312b4cccb70`, `9d4a9d81c2ca`, `c65f87d9d862`.

Image publique : [mohcinekh2003/roombook-api](https://hub.docker.com/r/mohcinekh2003/roombook-api).

Digest publié : `sha256:a319fc420d8404534f324fe5f6e2b953b0dd669f15a05f82a394f9971d482f06`.

Les volumes `pgdata` et `redisdata` sont nommés ; Redis utilise AOF. Le script SQL est monté en lecture seule dans le répertoire d'initialisation PostgreSQL. Les services `api`, `db` et `cache` ont la politique `unless-stopped`. Le profil Adminer utilise seulement backend. Les identifiants viennent de `.env` ; `.env.example` contient des valeurs factices. Aucun `.env` réel n'est versionné et l'image ne contient pas `/app/.env`.

### Ajustements vérifiés

- L'espace accidentel placé avant `-c` dans un contrôle Python du PDF a été supprimé.
- L'arrêt du PID 1 utilise `sh -c 'kill -TERM 1'`, disponible dans l'image minimale.
- L'utilisateur créé s'appelle `appuser` ; `USER 10001:10001` donne aussi un identifiant numérique conforme à Hadolint.
- Le contrôle nginx appelle `127.0.0.1` : `localhost` résolvait ici vers IPv6 tandis que nginx écoutait en IPv4.
- Les deux réseaux RoomBook sont des réseaux bridge distincts, conformément au sujet. Le réseau backend n'est pas déclaré `internal` : cet ajout empêchait ici la publication du port d'Adminer. L'isolation du proxy repose sur son absence du réseau backend et l'absence de ports hôtes pour db/cache/API. La variante de l'exercice 8 conserve son backend `internal`.

### Git et reproduction

Les exercices et RoomBook ont des commits séparés sur `feature/conteneurs`. Cette branche est publiée, puis fusionnée dans `main`. La branche historique `master` est avancée sur le même résultat afin que le dépôt par défaut contienne également TP4. Les commits TP1, TP2 et TP3 sont conservés.

Le test de partage a utilisé un vrai clone Git de la branche publiée et le projet Compose distinct `roombook-clone`. La pile d'origine a été arrêtée pendant ce test pour libérer le port 8000 ; ses volumes ont été conservés. Seuls les volumes jetables du clone ont été supprimés. RoomBook a ensuite été relancé avec une API et ses données d'origine.

Il n'y a pas de binôme : cette vérification a été réalisée sur le même poste, sans reconstruction locale de l'image API. Le test sur une deuxième machine et l'échange réel avec un camarade restent à faire lorsqu'un binôme sera disponible.

## Fichiers de preuve

- [verification.json](resultats/verification.json) : synthèse structurée et commandes avec codes de sortie.
- [execution.log](resultats/execution.log) : sorties réelles des commandes et contrôles HTTP, avec mots de passe masqués.

Le journal conserve les premières tentatives et les corrections, notamment le contrôle nginx et le profil Adminer. Les statuts finaux de toutes les rubriques de `verification.json` sont `valide`. Les échecs de connexion ou de résolution attendus servent à vérifier l'isolation ; ils ne constituent pas des services en panne dans la configuration finale.
