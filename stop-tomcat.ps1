$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$tomcatHome = Join-Path $projectRoot "tomcat\apache-tomcat-10.1.54"
$shutdownBat = Join-Path $tomcatHome "bin\shutdown.bat"

if (-not (Test-Path $shutdownBat)) {
    throw "Tomcat shutdown script not found: $shutdownBat"
}

Push-Location (Join-Path $tomcatHome "bin")
try {
    & .\shutdown.bat
}
finally {
    Pop-Location
}
