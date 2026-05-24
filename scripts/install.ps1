param(
    [string]$Python = "python"
)

$ErrorActionPreference = "Stop"
$BundleRoot = Split-Path -Parent $PSScriptRoot
$ServerRoot = Join-Path $BundleRoot "mcp-server"
$VenvPython = Join-Path $ServerRoot ".venv\Scripts\python.exe"

Push-Location $ServerRoot
try {
    if (-not (Test-Path -LiteralPath $VenvPython)) {
        & $Python -m venv .venv
    }
    & $VenvPython -m pip install -U pip
    & $VenvPython -m pip install -e .
    Write-Host "Installed MCP server:"
    Write-Host (Join-Path $ServerRoot ".venv\Scripts\douyin-mcp-server.exe")
}
finally {
    Pop-Location
}
