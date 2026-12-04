# Compte rendu TP2 — Dockerfile

Les six exercices ont été exécutés avec succès le 4 décembre 2026. Les fichiers du sujet ont été conservés, avec une variante sans EXPOSE et la forme exec nécessaires aux comparaisons.

## Exercice 1

Le site affiche `Mon premier Dockerfile`. Il fonctionne avec et sans la ligne EXPOSE, avec publication explicite du port. CMD et ENTRYPOINT sont hérités de `nginx:alpine`. Les déclarations EXPOSE héritées de l’image de base restent aussi présentes ; retirer la ligne du Dockerfile enfant n’efface pas les métadonnées du parent.

Le premier essai sur 8080 a échoué car ce port était occupé. Les essais ont été refaits sur 18080, puis le conteneur final `site` a été lancé sur 8082.

## Exercice 2

- `salut:cmd` affiche `Bonjour le monde`. Avec l’argument `date`, CMD est remplacé.
- `salut:entry` conserve `echo Bonjour`. Les arguments de `docker run` remplacent CMD et sont ajoutés à ENTRYPOINT.
- Arrêt de `p1` (forme shell) : **1,723 s**.
- Arrêt de `p2` (forme exec) : **1,634 s**.

Sur cette image Alpine, les deux listes de processus montrent `ping localhost` en PID 1. Le shell remplace ici cette commande simple par le programme. Le test ne montre donc pas d’écart important d’arrêt ; il ne faut pas inventer un délai de dix secondes. La forme exec reste l’expression directe du programme à lancer.

## Exercice 3

Les valeurs par défaut donnent l’environnement `production` et une date `inconnue`. La seconde construction utilise Alpine 3.19 et la date du 4 décembre 2026. `APP_ENV=recette` est appliqué sans reconstruction. Les ARG ne sont pas présents dans l’environnement du conteneur ; BUILD_DATE est toutefois recopié dans APP_MESSAGE par ENV.

## Exercice 4

| Reconstruction après modification du code | Durée |
|---|---:|
| Mauvais ordre, `api:lent` | 17,849 s |
| Bon ordre, `api:rapide` | 2,780 s |

La sortie BuildKit confirme que `RUN npm install --omit=dev` est `CACHED` avec le bon ordre. Le gain mesuré dépend de la machine et du réseau ; la conservation de cette couche est la vérification principale.

## Exercice 5

Sans `.dockerignore`, `/app` contient `.env`, `logs`, les Dockerfiles et les dépendances copiées depuis le poste. Avec les exclusions, les fichiers parasites sont absents. `node_modules` existe encore dans l’image car il est créé par npm dans Linux ; c’est sa copie depuis le poste qui est exclue.

BuildKit a affiché jusqu’à 2,45 MB transférés avant exclusion, puis 100 B pour le contexte du second essai. Ces chiffres dépendent aussi du cache de transfert : `--no-cache` ne force pas la retransmission de tous les fichiers déjà connus. Les listes du contenu de l’image confirment l’exclusion effective.

## Exercice 6

Valeurs de `docker image inspect --format '{{.Size}}'`, converties en Mio :

| Image | Taille |
|---|---:|
| `python:3.12` | 393,02 Mio |
| `python:3.12-slim` | 41,27 Mio |
| `python:3.12-alpine` | 17,23 Mio |
| `curl:gros` | 47,14 Mio |
| `curl:leger` | 31,35 Mio |

L’image curl légère est **33,5 %** plus petite. Le nettoyage dans une couche ultérieure ne retire pas les données des couches précédentes ; le RUN regroupé et `--no-install-recommends` réduisent ici la taille.

Les mesures exactes et commandes sélectionnées sont dans [resultats](resultats).
