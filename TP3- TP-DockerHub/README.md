# TP3 — TP-DockerHub

Les exercices locaux et la publication Docker Hub sont validés. Le 17 décembre 2026, les trois images ont été publiées sous **`mohcinekh2003`**, retéléchargées et testées : chaque serveur répond en HTTP 200.

- [monsite:1.0](https://hub.docker.com/r/mohcinekh2003/monsite)
- [monapp:1.1](https://hub.docker.com/r/mohcinekh2003/monapp)
- [nginx-perso:1.0](https://hub.docker.com/r/mohcinekh2003/nginx-perso)

L’utilisateur n’ayant pas de binôme, la vérification de téléchargement a été réalisée en solo depuis ses propres dépôts. Aucun échange réel avec un camarade n’est déclaré.

Le sujet emploie `etudiant-a` et `etudiant-b` comme comptes d’exemple. Les noms `web`, `web2`, `essai`, `donnees`, `monapp`, `nginx-perso`, `voisin` et `voisin-web` sont conservés.

## Exercices 1 à 4 — Installation et images

```powershell
docker version
docker info
docker run hello-world
docker search nginx
docker pull nginx:alpine
docker pull nginx:latest
docker images
docker image inspect nginx:alpine
docker history nginx:alpine
docker rmi nginx:latest
```

Le client contacte le moteur, qui télécharge l’image si nécessaire, crée le conteneur et renvoie sa sortie. Repérer Cmd, ExposedPorts et Env dans l’inspection.

## Exercice 5 — Conteneur interactif

```powershell
docker run -it --rm ubuntu:24.04 bash
```

Dans le conteneur : `cat /etc/os-release`, `ps aux`, `hostname`, `ls /home`, puis `exit`. Si `ps` est absent de l’image minimale, installer `procps` dans ce conteneur. La réalisation automatique a utilisé un shell non interactif pour capturer ces mêmes commandes.

## Exercices 6 à 9 — Conteneurs

Le port 8080 étant occupé sur le poste, le port hôte est 18080. Les conteneurs de démonstration ont été arrêtés à la demande de l’utilisateur ; ces commandes permettent de reproduire les manipulations dans un état initial propre.

```powershell
docker run -d --name web -p 127.0.0.1:18080:80 nginx:alpine
docker ps
docker logs -f web
docker stats
docker exec -it web sh
```

Dans le conteneur :

```sh
cd /usr/share/nginx/html
echo '<h1>Bonjour depuis mon conteneur</h1>' > index.html
exit
```

Ouvrir http://localhost:18080. `run` crée un conteneur ; `exec` lance une commande dans un conteneur actif.

Le sujet utilise `web2` sans le créer. La création est ajoutée avant le cycle de vie :

```powershell
docker run -d --name web2 nginx:alpine
docker stop web2
docker ps
docker ps -a
docker start web2
docker rm web2
# Le refus est attendu : web2 tourne encore.
docker rm -f web2
```

## Exercices 10 et 11 — Persistance

```powershell
docker run --name essai alpine sh -c 'echo important > /donnee.txt'
docker rm essai
docker run --rm alpine cat /donnee.txt
# Le fichier absent est le résultat attendu.
docker volume create donnees
docker run --rm -v donnees:/data alpine sh -c 'echo important > /data/note.txt'
docker run --rm -v donnees:/data alpine cat /data/note.txt
docker volume ls
docker volume inspect donnees
```

Le deuxième conteneur retrouve `important` grâce au volume. Le volume du test a ensuite été supprimé lors du nettoyage prévu.

## Exercices 16 et 17 — Publication

La réalisation utilise `docker login` et son code de validation dans le navigateur, avec le compte `mohcinekh2003`. La commande a répondu `Login Succeeded`. Un jeton saisi manuellement n’a pas été nécessaire.

La méthode du sujet avec un jeton personnel reste possible : utiliser `docker login -u mohcinekh2003` et coller le jeton uniquement à l’invite du mot de passe.

```powershell
docker login
docker commit -m 'Page accueil personnalisee' web nginx-perso:1.0
docker tag api:rapide monapp:1.1
docker tag monapp:1.1 mohcinekh2003/monapp:1.1
docker tag nginx-perso:1.0 mohcinekh2003/nginx-perso:1.0
docker push mohcinekh2003/monapp:1.1
docker push mohcinekh2003/nginx-perso:1.0
```

Le compte réel de cette réalisation est `mohcinekh2003`. Aucun espace n’est autorisé entre le compte, `/` et le dépôt.

Le script [publier.ps1](publier.ps1) étiquette et publie les images avec le compte déjà connecté. Ajouter `-Connexion` pour démarrer une nouvelle connexion :

```powershell
.\publier.ps1 -DockerId 'mohcinekh2003'
```

`monapp:1.1` désigne ici l’API du TP2, car sa construction est absente du PDF TP3. Le port interne de cette API est 3000. `nginx-perso:1.0` a bien été créé depuis le conteneur modifié et testé dans un nouveau conteneur.

## Exercice 19 — Image du camarade

Les références doivent correspondre aux images réellement publiées par le camarade :

```powershell
docker run -d --name voisin -p 127.0.0.1:5001:3000 etudiant-b/monapp:1.1
docker run -d --name voisin-web -p 127.0.0.1:8083:80 etudiant-b/nginx-perso:1.0
```

Le script [binome.ps1](binome.ps1) reste fourni pour un échange ultérieur. L’utilisateur a indiqué « pas de binôme » : aucun compte de camarade n’a été inventé.

La vérification en solo a effectivement retiré les références locales du compte, téléchargé à nouveau les trois images depuis Docker Hub, comparé leurs couches et configurations, puis démarré un conteneur temporaire pour vérifier chaque réponse HTTP. Les conteneurs temporaires ont été supprimés. Les preuves sont dans [resultats/publication.json](resultats/publication.json) et [resultats/publication.log](resultats/publication.log).

## Exercice 20 — Nettoyage

`web2`, `essai`, les conteneurs de vérification et le volume `donnees` créés pendant les tests ont été supprimés. Après les démonstrations initiales, les conteneurs `site`, `api` et `web` ont été arrêtés à la demande de l’utilisateur. Les tests de téléchargement du 17 décembre ont utilisé uniquement des conteneurs temporaires, supprimés après vérification. Les images restent disponibles localement et sur Docker Hub.

Les exercices 12 à 15 et 18, ainsi que la partie 5, sont absents du PDF fourni. Les ressources `web-dev`, `serveur` et `labo` mentionnées au nettoyage ne sont pas créées dans ces pages ; aucune ressource étrangère aux TP n’a été supprimée.

Les résultats sont dans [COMPTE_RENDU.md](COMPTE_RENDU.md) et [resultats](resultats).
