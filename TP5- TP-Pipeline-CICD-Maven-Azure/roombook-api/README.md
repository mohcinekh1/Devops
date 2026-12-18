# RoomBook API

Projet Java du TP « Automatisation du pipeline CI/CD », package `ma.insea.roombook`.
Java 17 ou plus récent ; Maven Wrapper fixé à 3.9.9. Aucun IDE particulier n'est nécessaire.

## Construire et lancer sous PowerShell

```powershell
.\mvnw.cmd clean verify
java -jar target/roombook-api-1.0.0-SNAPSHOT.jar
Invoke-Item target/site/jacoco/index.html
```

Le projet possède neuf tests : les sept d'origine, le test AssertJ de sélection des réservations et le test d'une fin antérieure au début.
Les sources sont compilées avec `release=17`. Le wrapper n'altère pas la version Maven générale du poste.

## Continuer dans Azure DevOps

Suivre [GUIDE_AZURE_DEVOPS.md](GUIDE_AZURE_DEVOPS.md), à partir de la création du dépôt Azure Repos `roombook-api`.
`azure-pipelines.yml` contient volontairement la version minimale pour l'exercice 8.
Les versions suivantes sont préparées dans `pipelines/` ; elles se copient progressivement à la racine.

| Version | Exercice | Contenu |
|---|---|---|
| `v1` | 8 | Pipeline minimal et outils |
| `v2` | 9 et 10 | Maven, tests JUnit et validation de PR |
| `v3` | 11 | Cache Maven, couverture JaCoCo et artefact `app` |
| `v4` | 12 | Stages `Build` et `DeployRecette`, environnement `recette` |
| `v5-docker` | 13, bonus | Image Docker via `dockerhub-connexion` |

La partie Maven est exécutée et validée localement. Les fichiers Azure ont été contrôlés comme YAML ; aucune exécution, politique de branche ou approbation Azure n'a encore été appliquée.
Les observations sont dans [COMPTE_RENDU.md](COMPTE_RENDU.md) et les preuves dans [resultats/](resultats/).
