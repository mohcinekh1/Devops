# Compte rendu TP3 — Docker Hub

| Exercices | État |
|---|---|
| 1–2 : moteur Docker et hello-world | Validés |
| 3–4 : recherche, téléchargement, inspection, historique et suppression | Validés |
| 5 : commandes dans Ubuntu | Validé |
| 6–9 : serveur, logs, statistiques, modification et cycle de vie | Validés |
| 10–11 : données éphémères et volume `donnees` | Validés |
| 16 : compte et connexion Docker Hub | En attente de connexion |
| 17 : création de `nginx-perso:1.0` et préparation des tags | Validées localement ; publication non effectuée |
| 19 : image du camarade | En attente de l’identifiant du camarade |
| 20 : nettoyage des ressources du test | Validé ; `web` relancé ensuite pour la démonstration |

## Résultats observés

Le serveur affiche d’abord `Welcome to nginx!`, puis `Bonjour depuis mon conteneur`. La page personnalisée est aussi présente dans un nouveau conteneur créé depuis `nginx-perso:1.0` : la modification a donc bien été enregistrée dans l’image.

La suppression normale de `web2` actif est refusée, comme attendu. Sa suppression forcée fonctionne. Le fichier `/donnee.txt` est absent d’un nouveau conteneur après suppression de `essai`. Avec `donnees:/data`, un autre conteneur relit `important`.

La publication Docker Hub n’a pas été effectuée : aucun compte n’était connecté et aucun identifiant réel n’a été fourni. Les scripts de connexion, étiquetage et publication sont prêts. Le nom de compte ne doit pas être remplacé arbitrairement par celui de GitHub sans confirmation de l’identité Docker Hub.

Les commandes `docker tag monapp:1.1 etudiant-a/ nginx-perso:1.0` et `docker push etudiant-a/ nginx-perso:1.0` du PDF mélangent des noms et contiennent un espace invalide. La réalisation étiquette chaque image vers son propre dépôt, sans cet espace.

L’application `monapp:1.1` est un tag de `api:rapide` du TP2. Le mappage du conteneur `voisin` est donc `5001:3000`, adapté au port réel du serveur Node.js.

Les exercices manquants du PDF ne sont pas inventés. Les commandes nécessitant les images d’un camarade restent en attente.
