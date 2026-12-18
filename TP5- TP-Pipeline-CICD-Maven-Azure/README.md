# TP5 — Pipeline CI/CD Maven et Azure

Le projet [roombook-api](roombook-api/) conserve les noms et les versions du sujet.

**Partie locale terminée** : sept tests initiaux, reproduction puis correction du bug volontaire, AssertJ, neuf tests finaux, couverture JaCoCo et Maven Wrapper 3.9.9. Le JAR est compilé pour Java 17 et fonctionne.

**Partie Azure à appliquer par l'utilisateur** : aucune ressource Azure, politique de branche ou exécution distante n'est encore créée. Les versions du pipeline ont été préparées et leur syntaxe YAML est validée localement.

- [Guide Azure DevOps pas à pas](roombook-api/GUIDE_AZURE_DEVOPS.md)
- [Compte rendu local](roombook-api/COMPTE_RENDU.md)
- [Vérifications et preuves](roombook-api/resultats/)
- [Pipeline minimal initial](roombook-api/azure-pipelines.yml)
- [Versions suivantes du pipeline](roombook-api/pipelines/)

Pour continuer les exercices dans Azure Repos, utiliser le projet autonome déjà préparé dans `C:\Users\user\Downloads\roombook-api\roombook-api`. Son `pom.xml` et son YAML doivent être à la racine du dépôt Azure `roombook-api`.
La copie classée ici garde le rendu des cinq TP dans le dépôt GitHub commun. Le dossier `target/` est ignoré.

Le wrapper et les vérifications ne modifient pas la configuration Maven/Java générale du poste. Aucun IDE Eclipse n'est nécessaire.
