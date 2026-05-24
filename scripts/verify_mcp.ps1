$ErrorActionPreference = "Stop"
$BundleRoot = Split-Path -Parent $PSScriptRoot
$ServerRoot = Join-Path $BundleRoot "mcp-server"
$Python = Join-Path $ServerRoot ".venv\Scripts\python.exe"

if (-not (Test-Path -LiteralPath $Python)) {
    throw "Missing venv. Run scripts\install.ps1 first."
}

Push-Location $ServerRoot
try {
    & $Python -c "import douyin_mcp_server.server as s; print(s.mcp.name)"
}
finally {
    Pop-Location
}
