param([Parameter(Mandatory=$true)][string]$Camarade)
$ErrorActionPreference = 'Stop'
docker run -d --name voisin -p 127.0.0.1:5001:3000 "$Camarade/monapp:1.1"
if ($LASTEXITCODE -ne 0) { throw 'Lancement de monapp échoué.' }
docker run -d --name voisin-web -p 127.0.0.1:8083:80 "$Camarade/nginx-perso:1.0"
if ($LASTEXITCODE -ne 0) { throw 'Lancement de nginx-perso échoué.' }
