# Compte rendu TP3 — Docker Hub

Publication et vérifications terminées le **17 décembre 2026**, compte **mohcinekh2003**.

| Exercices | État |
|---|---|
| 1–2 : moteur Docker et hello-world | Validés |
| 3–4 : images et inspection | Validés |
| 5 : commandes dans Ubuntu | Validé |
| 6–9 : serveur, logs, modification et cycle de vie | Validés |
| 10–11 : données éphémères et volume donnees | Validés |
| 16 : compte et connexion Docker Hub | Validé : Login Succeeded |
| 17 : création, étiquetage et publication | Validés : trois images publiées |
| 19 : téléchargement et exécution | Vérification en solo validée ; échange réel avec un camarade non effectué, faute de binôme |
| 20 : nettoyage | Validé : conteneurs temporaires supprimés |

## Images publiées

| Image | Téléchargement | Test |
|---|---|---|
| [mohcinekh2003/monsite:1.0](https://hub.docker.com/r/mohcinekh2003/monsite) | Validé | HTTP 200 |
| [mohcinekh2003/monapp:1.1](https://hub.docker.com/r/mohcinekh2003/monapp) | Validé | HTTP 200 |
| [mohcinekh2003/nginx-perso:1.0](https://hub.docker.com/r/mohcinekh2003/nginx-perso) | Validé | HTTP 200 |

Le digest de chaque manifeste distant correspond à celui du push. Après retrait de la référence locale du compte et nouveau `docker pull`, la configuration et les couches sont identiques à celles de l’image source. Chaque image a été démarrée dans un conteneur temporaire, puis vérifiée en HTTP 200.

## Résultats observés

- `monsite:1.0` affiche « Mon premier Dockerfile ».
- `monapp:1.1` répond avec le JSON « API des salles ».
- `nginx-perso:1.0` affiche « Bonjour depuis mon conteneur ». L’image provient du conteneur nginx personnalisé, enregistré avec `docker commit`.
- La suppression normale de `web2` actif a été refusée, puis sa suppression forcée a fonctionné.
- `/donnee.txt` disparaît avec le conteneur `essai`. Avec `donnees:/data`, un autre conteneur a relu « important ».

## Adaptation sans binôme

L’utilisateur a indiqué ne pas avoir de binôme. La vérification en solo a donc utilisé les trois dépôts du compte `mohcinekh2003`. Elle valide publication, téléchargement et exécution. Elle ne constitue pas un échange réel entre deux personnes.

## Adaptations du sujet

Les espaces invalides dans les noms d’images du PDF ont été retirés. `web2` a été créé avant son cycle de vie. `monapp:1.1` est un tag de l’API `api:rapide` du TP2 et écoute sur 3000 ; le mappage d’un éventuel conteneur `voisin` est donc `5001:3000`.

La connexion a utilisé le code de validation de `docker login`, sans jeton communiqué dans le chat ni ajouté au dépôt. Les exercices 12 à 15 et 18 sont absents du PDF fourni ; leur contenu n’est pas inventé.

## Preuves

- [publication.json](resultats/publication.json) : références, digests et réponses HTTP.
- [publication.log](resultats/publication.log) : commandes et sorties de publication et téléchargement.
- [mesures.json](resultats/mesures.json) : état actualisé des exercices.

Les conteneurs permanents de démonstration restent arrêtés. Les tests du 17 décembre ont nettoyé leurs conteneurs temporaires.
