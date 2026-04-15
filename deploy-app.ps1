$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$warPath = Join-Path $projectRoot "target\central-health-database.war"
$tomcatHome = Join-Path $projectRoot "tomcat\apache-tomcat-10.1.54"
$webappsDir = Join-Path $tomcatHome "webapps"

Push-Location $projectRoot
try {
    mvn clean package

    if (-not (Test-Path $warPath)) {
        throw "WAR file not found: $warPath"
    }

    Copy-Item $warPath $webappsDir -Force
    Write-Output "Deployed: $warPath -> $webappsDir"
}
finally {
    Pop-Location
}
