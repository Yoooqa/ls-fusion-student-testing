$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$runDir = Join-Path $projectRoot "run"
$serverJar = Join-Path $runDir "lsfusion-server-6.1.jar"

New-Item -ItemType Directory -Force -Path $runDir | Out-Null

# Copy runtime files (so server can see them in working directory)
Copy-Item -Force (Join-Path $projectRoot "src\\main\\lsfusion\\StudentTesting.lsf") (Join-Path $runDir "StudentTesting.lsf")
Copy-Item -Force (Join-Path $projectRoot "src\\main\\resources\\lsfusion.properties") (Join-Path $runDir "lsfusion.properties")

if (-not (Test-Path $serverJar)) {
  $url = "https://download.lsfusion.org/java/lsfusion-server-6.1.jar"
  Write-Host "Downloading lsFusion server: $url"
  Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $serverJar
}

Write-Host "Starting lsFusion server from: $runDir"
Write-Host "If DB auth fails, edit: src\\main\\resources\\lsfusion.properties"

Push-Location $runDir
try {
  # Important: we run with classpath including "." so lsFusion can load modules/properties from run folder.
  # Using -jar would ignore "." and your StudentTesting.lsf would not be found.
  $cp = "$serverJar;."
  java --% -cp "$cp" -Dlsfusion.server.devmode=true -Dlsfusion.server.lightstart=true lsfusion.server.logics.BusinessLogicsBootstrap
} finally {
  Pop-Location
}

