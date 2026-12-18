# Étapes à appliquer dans Azure DevOps

La préparation locale est terminée : neuf tests passent, le JAR s'exécute et le wrapper utilise Maven 3.9.9.
Les actions suivantes sont à réaliser par toi dans Azure DevOps et dans PowerShell. Elles ne sont pas encore exécutées.
Les noms et la progression correspondent aux exercices 7 à 13 du sujet.

## 1. Ouvrir Azure DevOps et créer le dépôt — exercice 7

1. Connecte-toi sur https://dev.azure.com avec ton compte Microsoft.
2. Crée ou ouvre une organisation, puis un projet (par exemple `Devops`).
3. Ouvre **Repos → Files → menu des dépôts → New repository**.
4. Choisis Git, nomme le dépôt **roombook-api**, et ne coche pas l'ajout d'un README.
5. Clique sur **Clone** et copie l'URL HTTPS du dépôt. Elle ressemble à `https://dev.azure.com/organisation/projet/_git/roombook-api`.

Dans PowerShell, ouvre le projet autonome préparé dans Downloads :

```powershell
Set-Location 'C:\Users\user\Downloads\roombook-api\roombook-api'
git init -b main
git add .
git update-index --chmod=+x mvnw
git status
git commit -m "Projet RoomBook initial : code, tests et POM"
$urlAzure = Read-Host 'Colle l URL HTTPS du depot Azure roombook-api'
git remote add origin $urlAzure
git push -u origin main
```

Ces commandes d'initialisation sont prévues pour ce dossier Downloads, qui n'a pas encore de `.git`. Le dossier `HelloGit` est déjà le dépôt GitHub Devops : les commandes `git init` et `git remote add origin` ne sont pas à y répéter.
Vérifie avant le commit que `target/` est absent de la liste des fichiers ajoutés. Le wrapper et `.mvn/` doivent apparaître.
Effectue l'authentification Microsoft dans la fenêtre Git proposée. Si un jeton est demandé, saisis-le uniquement dans l'outil d'authentification ; il n'a pas à figurer dans un fichier ou dans l'URL du dépôt.

## 2. Créer et lancer le pipeline minimal — exercice 8

Le fichier racine `azure-pipelines.yml` contient déjà la version 1.

1. Dans Azure DevOps : **Pipelines → Pipelines → New pipeline** (ou **Create pipeline**).
2. Choisis **Azure Repos Git**, puis **roombook-api**.
3. Choisis **Existing Azure Pipelines YAML file**.
4. Branche : `main` ; chemin : `/azure-pipelines.yml`.
5. Clique **Continue**, puis **Run**. Autorise l'accès du pipeline au dépôt si Azure le demande.
6. Ouvre le job et ses étapes : le message Bonjour et les versions Java/Maven doivent apparaître.

Si Azure indique `No hosted parallelism has been purchased or granted`, demande l'activation du quota gratuit Microsoft ou configure un agent auto-hébergé. La procédure détaillée est liée à la fin du guide.

## 3. Activer Maven et les résultats de tests — exercice 9

Dans le dossier Downloads :

```powershell
Copy-Item pipelines/azure-pipelines-v2.yml azure-pipelines.yml -Force
git add azure-pipelines.yml
git commit -m "CI : construire et publier les tests Maven"
git push
```

Dans **Pipelines → Runs**, ouvre la nouvelle exécution : la tâche `Maven@4` doit réussir et l'onglet **Tests** doit afficher les neuf tests.
Le fichier utilise JDK 17 sur l'agent. Le wrapper 3.9.9 est fourni pour la reproduction locale ; `Maven@4` utilise la distribution Maven de l'agent, conformément au pipeline du sujet.

Pour la comparaison demandée, remplace temporairement la tâche Maven par :

```yaml
steps:
  - script: mvn -B -ntp clean verify
    displayName: Maven par une simple commande
```

Garde `trigger` et `pool`. Commit et push, compare les journaux et la publication des tests, puis rétablis le fichier `v2` avec les trois commandes de commit/push ci-dessus (en adaptant le message).

## 4. Protéger main — exercice 10

Dans **Repos → Branches → menu de main → Branch policies** :

1. Active **Require a minimum number of reviewers**, nombre **1**.
2. Pour ce TP en solo, coche **Allow requestors to approve their own changes** et laisse désactivée l'interdiction du vote du dernier auteur des modifications si elle empêche ton propre vote.
3. Dans **Build Validation**, ajoute le pipeline créé : déclenchement **Automatic**, exigence **Required**.

À partir de maintenant, les changements passent par des branches et des pull requests. Les modifications suivantes ne sont pas poussées directement sur `main`.

Dans PowerShell :

```powershell
git switch main
git pull --ff-only
git switch -c fix/chevauchement
notepad src/main/java/ma/insea/roombook/Reservation.java
```

Dans `chevauche`, remplace temporairement le retour par le bug volontaire suivant :

```java
return salle.equals(autre.salle)
        && debut.isBefore(autre.fin)
        && !autre.debut.isAfter(fin);
```

Cette variante fait échouer le test des créneaux consécutifs fourni. Le PDF rend inclusive l'autre comparaison, ce qui ne déclenche pas l'échec annoncé avec l'ordre des réservations de ce test.

```powershell
git add src/main/java/ma/insea/roombook/Reservation.java
git commit -m "Simplifie la detection de chevauchement"
git push -u origin fix/chevauchement
```

Dans **Repos → Pull requests → New pull request**, crée la PR `fix/chevauchement` vers `main`. Le build doit échouer sur `accepteDeuxCreneauxQuiSeSuivent` ; la fusion est bloquée. Garde une capture.

Rétablis sur la même branche le code correct :

```java
return salle.equals(autre.salle)
        && debut.isBefore(autre.fin)
        && autre.debut.isBefore(fin);
```

Puis :

```powershell
.\mvnw.cmd test
git add src/main/java/ma/insea/roombook/Reservation.java
git commit -m "Corriger les creneaux consecutifs"
git push
```

La validation repart automatiquement. Quand elle est verte, approuve la PR puis clique **Complete**. Garde une capture du succès.

## 5. Ajouter cache, couverture et artefact — exercice 11

```powershell
git switch main
git pull --ff-only
git switch -c ci/cache-couverture
Copy-Item pipelines/azure-pipelines-v3.yml azure-pipelines.yml -Force
git add azure-pipelines.yml
git commit -m "CI : cache Maven, couverture et artefact app"
git push -u origin ci/cache-couverture
```

Crée une PR vers `main`, attends la validation, approuve et fusionne. Après fusion, le pipeline se relance sur `main`.
La version 3 publie JaCoCo, les tests JUnit et le JAR sous l'artefact **app**. `UseDotNet@2` prépare le prérequis du publieur de couverture ; les sources de l'application restent Java.

1. Ouvre **Tests** : neuf tests, zéro erreur.
2. Ouvre **Code Coverage** : compare les résultats au rapport local.
3. Dans le résumé, ouvre **published** ou **Artifacts**, puis télécharge **app**.
4. Décompresse et lance le JAR téléchargé avec `java -jar`.
5. Pour observer le cache, crée une autre branche depuis `main`, ajoute une petite modification au README, puis fais une PR. Compare les étapes `Cache du depot Maven` et Maven entre les exécutions. Un cache trouvé est l'indicateur principal ; le temps peut varier avec l'agent.

## 6. Créer recette et son approbation — exercice 12

1. Ouvre **Pipelines → Environments → New environment**.
2. Nom : **recette** ; ressource : **None**.
3. Ouvre cet environnement → **Approvals and checks → + → Approvals**.
4. Ajoute ton compte comme approbateur. Autorise l'approbation de tes propres exécutions pour ce TP en solo, puis enregistre.

Crée la PR de la version 4 :

```powershell
git switch main
git pull --ff-only
git switch -c ci/deploiement-recette
Copy-Item pipelines/azure-pipelines-v4.yml azure-pipelines.yml -Force
git add azure-pipelines.yml
git commit -m "CD : deployer en recette apres approbation"
git push -u origin ci/deploiement-recette
```

Dans la PR, seul **Build** s'exécute : **DeployRecette** est ignoré grâce à la condition sur `refs/heads/main`.
Fusionne la PR une fois la validation réussie. Le pipeline lancé sur `main` exécute Build, puis attend une approbation. Clique **Review → Approve**. Autorise l'utilisation de l'environnement par le pipeline si Azure demande cette permission.
Le stage **DeployRecette** télécharge automatiquement l'artefact **app** et lance son JAR. Sa sortie doit contenir `RoomBook 1.0.0-SNAPSHOT : 1 reservation(s) enregistree(s).`
Ouvre **Environments → recette → Deployments** : l'historique doit montrer le commit déployé.
Le déploiement du sujet est une exécution de démonstration sur l'agent ; aucune VM Azure n'est à créer pour cette étape.

## 7. Bonus : publier l'image — exercice 13

1. Dans **Project settings → Service connections → New service connection**, choisis **Docker Registry → Docker Hub**.
2. Nom : **dockerhub-connexion** ; Docker ID : **mohcinekh2003** ; utilise un jeton Docker Hub.
3. Dans une nouvelle branche issue de `main`, copie `pipelines/azure-pipelines-v5-docker.yml` vers `azure-pipelines.yml`, commit et push, puis crée et fusionne la PR.
4. Lors de la première utilisation, autorise ce pipeline à utiliser la connexion si Azure le demande.
5. Le stage **Image** publie `mohcinekh2003/roombook-api` avec les tags du numéro de build et `latest`. Le tag `1.0` déjà utilisé pour le TP Compose n'est pas remplacé par cette configuration.

`eclipse-temurin` est le nom d'une image Java dans le Dockerfile, et n'implique pas l'utilisation de l'IDE Eclipse.

## 8. Captures à conserver pour le rendu

- Le dépôt Azure Repos avec le wrapper et sans `target/`.
- Le pipeline minimal réussi, puis les neuf tests publiés.
- La politique de branche et la PR bloquée, puis corrigée.
- Le cache trouvé, la couverture et l'artefact `app` téléchargé.
- L'attente d'approbation, le déploiement réussi et l'historique `recette`.
- Pour le bonus, le stage Image et les tags publiés dans Docker Hub.

La comparaison GitHub Actions de la partie 5 du PDF est facultative et n'est pas activée ici.

## Documentation vérifiée

- [Maven@4](https://learn.microsoft.com/en-us/azure/devops/pipelines/tasks/reference/maven-v4?view=azure-pipelines)
- [Couverture JaCoCo et prérequis du publieur](https://learn.microsoft.com/en-us/azure/devops/pipelines/tasks/reference/publish-code-coverage-results-v2?view=azure-pipelines)
- [Politiques de branche](https://learn.microsoft.com/en-us/azure/devops/repos/git/branch-policies?view=azure-devops)
- [Approbations](https://learn.microsoft.com/en-us/azure/devops/pipelines/process/approvals?view=azure-devops)
- [Agents et quota de jobs](https://learn.microsoft.com/en-us/azure/devops/pipelines/licensing/concurrent-jobs?view=azure-devops)
