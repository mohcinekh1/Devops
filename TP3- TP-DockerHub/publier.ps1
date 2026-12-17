param([string]$DockerId = 'mohcinekh2003', [switch]$Connexion)
$ErrorActionPreference = 'Stop'

if ($Connexion) {
    docker login
    if ($LASTEXITCODE -ne 0) { throw 'Connexion Docker Hub echouee.' }
}

$images = @(
    @{Source='monsite:1.0'; Cible="$DockerId/monsite:1.0"},
    @{Source='monapp:1.1'; Cible="$DockerId/monapp:1.1"},
    @{Source='nginx-perso:1.0'; Cible="$DockerId/nginx-perso:1.0"}
)
foreach ($image in $images) {
    docker tag $image.Source $image.Cible
    if ($LASTEXITCODE -ne 0) { throw "Étiquetage échoué : $($image.Cible)" }
    docker push $image.Cible
    if ($LASTEXITCODE -ne 0) { throw "Publication échouée : $($image.Cible)" }
}
