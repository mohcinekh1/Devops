# TP1 — TP-Git

Réalisation dans le dépôt partagé : [mohcinekh1/Devops](https://github.com/mohcinekh1/Devops).

## Travail repris et terminé

Les deux commits déjà présents dans `HelloGit` ont été conservés : `a22fe69 Premier commit` et `8405f9b Readme file was changed`.
La reprise des manipulations commence à la question 41. Les questions précédentes sont expliquées ci-dessous ; les étapes intermédiaires de sélection des fichiers ne peuvent pas être déduites des seuls commits existants.

| Travail | Résultat vérifié |
|---|---|
| Git dans CMD et Git Bash | `git version 2.49.0.windows.1` dans les deux consoles |
| Dépôts `MyGitCMD` et `MyGitMW` | Initialisés dans un espace temporaire, examinés, puis supprimés |
| `.gitignore` | `log.txt` et `Build/conf.txt` effectivement ignorés |
| `firstBranch` | Créée, utilisée, publiée sur GitHub et fusionnée dans `master` |
| `Secondhtlmfile.html` | Présent sur `firstBranch`, absent sur `master` avant la fusion, présent après |
| Dépôt distant | `origin` pointe vers `https://github.com/mohcinekh1/Devops.git` |
| Publication | Commits et branche `firstBranch` envoyés sur GitHub |
| README | Modification locale publiée, puis renommage de `.txt` en `.md` avec `<h1>My App </h1>` |
| Clone | Copie indépendante créée avec `git clone --branch master` |
| Modification distante | `index.html` modifié via l’API GitHub, puis récupéré par `git pull --ff-only` |
| Second `pull` | `Already up to date.` |
| Java | `HelloGit` et `TestGit`, package `ma.estem.git`, compilés et exécutés |
| Java sans Eclipse | Compilation et exécution avec le JDK, selon la consigne du 17 décembre 2026 |

## Partie 1 — Réponses aux questions

### Installation, console et configuration — questions 1 à 18

- Git étant déjà installé, aucune réinstallation n’a été faite. Le fichier `ReleaseNotes.html` décrit les nouveautés, corrections et problèmes connus de Git for Windows, ainsi que les différences propres à Windows. Le fichier installé correspond à la version 2.49.0.
- Git Bash fournit Bash et des outils Unix, par exemple `touch`, `ls` et `cat`. CMD est l’interpréteur Windows et utilise notamment `dir` et `type`. Les deux peuvent lancer le même exécutable Git quand son dossier est dans le PATH.
- La commande correcte est `git --version`, sans espace entre les deux tirets et `version`.
- `git config --list` affiche la configuration effective. `--show-origin` indique le fichier d’origine d’une valeur ; `--show-scope` indique sa portée.
- `--system` concerne l’installation, `--global` concerne l’utilisateur, `--local` concerne le dépôt. Ces options seules ne demandent pas un affichage : ajouter `--list`, une clé à lire, ou `--edit` selon le besoin.
- Le fichier système `gitconfig` n’a pas d’extension ; le fichier utilisateur se nomme `.gitconfig` ; le fichier propre au dépôt est `.git/config`. Une valeur locale prend le dessus sur une valeur globale, qui prend le dessus sur une valeur système.
- `git config --system --edit`, `--global --edit` et `--local --edit` ouvrent les fichiers correspondants dans l’éditeur configuré. L’édition locale exige un dépôt Git ; l’édition système peut exiger des droits supplémentaires.
- La capture du sujet sélectionne Notepad++ comme éditeur. L’éditeur réellement employé dépend de l’installation, de `core.editor` et des variables d’environnement. Aucun éditeur interactif n’a été ouvert pendant cette exécution.
- La clé correcte est `user.name`, et non `use.name`. `user.name` et `user.email` identifient l’auteur des commits ; ils ne connectent pas à GitHub. Les valeurs déjà configurées sur la machine ont été conservées.
- Après configuration de l’identité, les mêmes clés apparaissent dans `git config --list` et dans le fichier utilisateur. Les tirets typographiques du PDF doivent être remplacés par les tirets ASCII des commandes.

### Initialisation et suivi — questions 19 à 40

- `git init` crée le dossier caché `.git`, contenant la base d’objets, les références, l’index et la configuration du dépôt. Le nom de la branche peut apparaître dans l’invite Git Bash.
- `git status` distingue les fichiers non suivis, les modifications non sélectionnées et les modifications sélectionnées pour le prochain commit.
- `touch README.txt` crée un fichier vide s’il n’existe pas ; sinon il met à jour sa date. `echo ... > README.txt` remplace son contenu.
- `git add README.txt` sélectionne son état courant dans l’index. `git rm --cached README.txt` le retire de l’index en conservant le fichier sur disque. `git add *.txt` sélectionne les fichiers correspondants ; `git add .` sélectionne les changements sous le dossier courant.
- Un commit sans message saisi dans l’éditeur est annulé si le message reste vide. Une ligne de commentaire commençant par `#` n’est pas un message de commit tant qu’elle reste commentée.
- Modifier un fichier suivi ne sélectionne pas automatiquement sa nouvelle version. Il faut `git add` avant un commit ordinaire. `git commit -m 'Readme file was changed'` fournit le message directement.
- Les deux commits initiaux existants ont été conservés plutôt que recréés.

### Fichiers ignorés — questions 41 à 50

- `.gitignore` évite de proposer les fichiers non suivis correspondant à ses règles. Il ne retire pas automatiquement un fichier déjà versionné.
- Les règles `log.txt`, `Log.txt` et `/Build/` ont été ajoutées, puis vérifiées avec `git check-ignore -v log.txt Build/conf.txt`.
- Git ne suit pas les dossiers vides. `Build` n’apparaît donc pas seul ; `conf.txt` ferait apparaître un fichier non suivi avant application de la règle d’exclusion.
- Le commit `changed` enregistre `.gitignore`. Le journal et `Build/conf.txt` restent locaux.
- Après classement des TP dans des sous-dossiers, les règles communes ont été étendues avec `**/Build/` et `**/log.txt`.

### Branches et fusion — questions 51 à 59

- `git branch firstBranch` crée la branche sans changer de branche active. `git checkout firstBranch` déplace ensuite HEAD sur cette branche et adapte les fichiers du répertoire de travail.
- `Secondhtlmfile.html` et la modification de `index.html` sont enregistrés par `from branch`.
- Le retour sur `master` restaure l’état des fichiers de cette branche. Revenir sur `firstBranch` fait réapparaître son fichier et sa version de `index.html`.
- Le sujet omet le retour sur `master` avant la fusion : fusionner `firstBranch` alors qu’elle est déjà active ne ferait rien. La réalisation revient donc sur `master`, puis utilise `git merge --no-ff firstBranch` pour conserver une fusion visible dans le graphe.
- La branche `firstBranch` est conservée et publiée. L’historique d’origine n’a pas été réécrit.

## Partie 2 — GitHub et synchronisation

- Le dépôt demandé étant déjà créé, il a été utilisé directement. Un seul dépôt est conservé pour les trois TP.
- `git remote` affiche les noms des dépôts distants ; `git remote -v` précise leurs URL de lecture et d’écriture. `git push -u origin master` publie `master` et configure sa branche de suivi.
- Un commit local ne modifie pas GitHub avant `push`. Cela a été vérifié en comparant `HEAD` avec `origin/master` avant la publication du README.
- L’extension `.md` permet à GitHub de rendre le Markdown et le HTML autorisé, dont le titre `<h1>My App </h1>`.
- Un clone contient les fichiers suivis, la base Git et un distant `origin`. La copie de démonstration est indépendante du dossier initial.
- `index.html` a été modifié directement côté GitHub via son API Contents, puis récupéré localement. Ce changement distant n’a pas été simulé par une simple modification locale.
- Le premier `git pull --ff-only` a fait avancer `master` ; le second a répondu `Already up to date.`.
- `git log` affiche les commits et leurs métadonnées ; `git log -- index.html` filtre l’historique du fichier ; `--oneline` raccourcit la présentation ; `--graph` dessine les relations entre branches ; `-1` limite au dernier commit.
- Les principaux espaces d’un dépôt GitHub servent respectivement au code, aux issues, aux pull requests, aux workflows Actions, aux projets, au wiki, à la sécurité, aux statistiques et aux paramètres, selon les fonctions activées et les droits du compte.
- Dans Git GUI, les zones de fichiers non sélectionnés, de fichiers sélectionnés, de différences et de message de commit correspondent au même index Git que la ligne de commande. La fenêtre graphique n’a pas été utilisée ; le graphe et les différences ont été consultés en CLI.
- L’authentification a utilisé le gestionnaire d’identifiants Git existant. Aucun mot de passe ni jeton n’est ajouté au dépôt.

## Partie 3 — Java sans Eclipse

Conformément à la consigne du 17 décembre 2026, cette partie est réalisée en ligne de commande avec le JDK. L’utilisation d’Eclipse et d’EGit ne fait plus partie du travail demandé.

Le dossier [HelloGit](HelloGit) contient :

- `src/ma/estem/git/HelloGit.java` : classe dont la méthode `main` affiche `Hello Git !`.
- `src/ma/estem/git/TestGit.java` : deuxième classe demandée par le sujet.
- `lancer.ps1` : compilation des deux sources avec `javac --release 17`, puis exécution de la classe choisie.

Les deux exécutions ont été vérifiées avec succès. Les fichiers compilés sont créés dans `Build/classes`, qui reste ignoré par Git. Les anciens fichiers de configuration Eclipse ont été retirés du projet.

Depuis le dossier `HelloGit` de ce TP :

```powershell
.\lancer.ps1
.\lancer.ps1 -Classe TestGit
```

Git gère les fichiers sources et les versions du projet. `git add` sélectionne les changements, `git commit` les enregistre localement et `git push` les publie dans le dépôt commun.

## Organisation finale

Les fichiers de démonstration de TP1 ont été déplacés dans `TP1- TP-Git`, après les manipulations du sujet, pour laisser la racine du dépôt accueillir les trois TP. Git conserve leur historique de renommage.

Les preuves sélectionnées sont dans [resultats/execution.log](resultats/execution.log). Les informations d’authentification et les données étrangères au TP n’y sont pas incluses.
