# Compte rendu local — TP5 Maven et Azure Pipelines

Vérification du 18 décembre 2026 sur le projet fourni `roombook-api`.
Exercices Maven 1 à 6 terminés ; exercices Azure 7 à 13 préparés et à appliquer manuellement selon [le guide](GUIDE_AZURE_DEVOPS.md).

## Résultats

| Contrôle | Résultat observé |
|---|---|
| Environnement | Maven 3.9.9, JDK Oracle 24.0.1 ; compilation `release=17` |
| Projet initial | Sept tests réussis et JAR exécutable |
| Bug volontaire | Échec de `accepteDeuxCreneauxQuiSeSuivent` ; aucun JAR après `clean package` ; code correct ensuite rétabli |
| AssertJ | Version 3.26.0 en portée test ; ajout de `listeLesReservationsDUneSalle` ; huit tests réussis |
| Couverture avant le test constructeur | 26/37 lignes couvertes, soit 70.27 % |
| Test supplémentaire | `ReservationTest.refuseUneFinAnterieureAuDebut` vérifie le refus d'une fin antérieure au début |
| Couverture finale | 27/37 lignes couvertes, soit 72.97 % |
| Maven Wrapper | Distribution 3.9.9 ; `mvnw.cmd clean verify` réussi |
| Tests finaux | Neuf tests, zéro échec, zéro erreur, zéro test ignoré |
| JAR final | `RoomBook 1.0.0-SNAPSHOT : 1 reservation(s) enregistree(s).` |
| Pipeline | Cinq versions progressives et fichier racine initial ; syntaxe YAML contrôlée localement |
| Azure DevOps | Aucune exécution distante ni politique appliquée ; guide prêt pour l'utilisateur |

Le cycle Maven compile avant de tester puis d'empaqueter. `verify` atteint aussi la génération du rapport JaCoCo ; `clean` supprime `target`. Les rapports Surefire sont produits dans `target/surefire-reports/`, le rapport HTML JaCoCo dans `target/site/jacoco/index.html` et le JAR dans `target/`.

## Dépendances JUnit initiales

L'arbre contient 8 artefacts JUnit et bibliothèques associées, en comptant la dépendance directe `junit-jupiter` ; soit 7 artefacts transitifs distincts :

- `org.apiguardian:apiguardian-api:jar:1.1.2:test`
- `org.junit.jupiter:junit-jupiter-api:jar:5.10.2:test`
- `org.junit.jupiter:junit-jupiter-engine:jar:5.10.2:test`
- `org.junit.jupiter:junit-jupiter-params:jar:5.10.2:test`
- `org.junit.jupiter:junit-jupiter:jar:5.10.2:test`
- `org.junit.platform:junit-platform-commons:jar:1.10.2:test`
- `org.junit.platform:junit-platform-engine:jar:1.10.2:test`
- `org.opentest4j:opentest4j:jar:1.3.0:test`

Les sorties complètes de `dependency:tree`, Maven et du JAR sont dans [execution.log](resultats/execution.log).

## Correction de l'exemple du sujet

Le PDF rend inclusive la comparaison `debut` / `autre.fin`. Le test fourni crée d'abord 9h–11h, puis 11h–12h ; cette mutation ne fait pas échouer ce cas. La reproduction utilise donc temporairement `!autre.debut.isAfter(fin)`, qui rend inclusive la comparaison pertinente pour ce test. La version correcte avec les deux `isBefore` est rétablie dans les sources finales.

Les avertissements Jansi et Guava observés sous Java 24 n'ont pas bloqué les commandes vérifiées. Le JDK et le Maven du poste ne sont pas reconfigurés : les réglages utilisés pour la vérification restent limités au processus de travail.

## Preuves conservées

- [verification.json](resultats/verification.json) : commandes, statuts, tests et compteurs JaCoCo.
- [test-volontairement-casse.txt](resultats/test-volontairement-casse.txt) : rapport de l'erreur attendue.
- [jacoco-avant.xml](resultats/jacoco-avant.xml) et [jacoco-apres.xml](resultats/jacoco-apres.xml) : comparaison de couverture.

Les valeurs de couverture concernent l'ensemble du projet ; les classes de démonstration non testées expliquent la couverture globale partielle. Aucun seuil bloquant de couverture n'était demandé.
