# HelloGit — Java sans Eclipse

Projet du TP Git, package `ma.estem.git`, classes `HelloGit` et `TestGit`.
La partie Java est realisee avec le JDK en ligne de commande, conformement a la consigne du 17 decembre 2026.

## Executer

Un JDK 17 ou plus recent doit fournir `javac` et `java` dans le PATH.
Dans PowerShell, depuis ce dossier :

```powershell
.\lancer.ps1
.\lancer.ps1 -Classe TestGit
```

Les deux commandes compilent les sources et affichent `Hello Git !`.
Les classes compilees se trouvent dans `Build/classes`, ignore par Git.

Compilation et execution manuelles :

```powershell
javac --release 17 -encoding UTF-8 -d Build/classes src/ma/estem/git/HelloGit.java src/ma/estem/git/TestGit.java
java -cp Build/classes ma.estem.git.HelloGit
```

Le meme depot Git contient les trois TP. Les commits et publications sont realises avec Git en ligne de commande.
