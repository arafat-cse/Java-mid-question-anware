$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$tomcatHome = Join-Path $projectRoot "tomcat\apache-tomcat-10.1.54"
$startupBat = Join-Path $tomcatHome "bin\startup.bat"

if (-not (Test-Path $startupBat)) {
    throw "Tomcat startup script not found: $startupBat"
}

Push-Location (Join-Path $tomcatHome "bin")
try {
    & .\startup.bat
}
finally {
    Pop-Location
}
