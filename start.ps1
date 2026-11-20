param(
    [switch]$Headless,
    [switch]$BackendOnly,
    [switch]$FrontendOnly,
    [switch]$NoBrowser
)

# Fleet-standard delegate: the real launcher is web_sota\start.ps1 (central
# engine + repo fleet-start.config.ps1). The previous root script launched
# `uv run -m openmanus_mcp` (stdio MCP, never serves HTTP) so :10768 never
# answered. Same pattern as sakana-mcp / kyutai-mcp (2026-10-27).
$delegate = Join-Path $PSScriptRoot "web_sota\start.ps1"
if (-not (Test-Path $delegate)) {
    Write-Host "ERROR: Missing $delegate" -ForegroundColor Red
    exit 1
}

$args = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', $delegate)
if ($Headless) { $args += '-Headless' }
if ($BackendOnly) { $args += '-BackendOnly' }
if ($FrontendOnly) { $args += '-FrontendOnly' }
if ($NoBrowser) { $args += '-NoBrowser' }

& powershell.exe @args
exit $LASTEXITCODE
