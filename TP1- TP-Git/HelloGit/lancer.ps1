param(
    [ValidateSet('HelloGit', 'TestGit')]
    [string]$Classe = 'HelloGit'
)
$ErrorActionPreference = 'Stop'
$classesDir = Join-Path $PSScriptRoot 'Build\classes'
$helloSource = Join-Path $PSScriptRoot 'src\ma\estem\git\HelloGit.java'
$testSource = Join-Path $PSScriptRoot 'src\ma\estem\git\TestGit.java'
New-Item -ItemType Directory -Path $classesDir -Force | Out-Null
javac --release 17 -encoding UTF-8 -d $classesDir $helloSource $testSource
if ($LASTEXITCODE -ne 0) { throw 'Compilation Java echouee.' }
java -cp $classesDir "ma.estem.git.$Classe"
if ($LASTEXITCODE -ne 0) { throw 'Execution Java echouee.' }
