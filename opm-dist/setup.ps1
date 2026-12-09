# OPM MCP Plugin Auto-Setup Script
# No project path needed — OPM auto-detects the project via pm_load's projectRoot parameter
$ErrorActionPreference = "Stop"
Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "  OPM Project Memory - Auto Setup" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# 1. Find where this script (and opm-server.exe) lives
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$exePath = Join-Path $scriptDir "opm-server.exe"

if (-not (Test-Path $exePath)) {
    Write-Host "[ERROR] opm-server.exe not found next to this script." -ForegroundColor Red
    Write-Host "        Expected: $exePath" -ForegroundColor Red
    exit 1
}

Write-Host "[1/3] Found binary: $exePath" -ForegroundColor Green

# 2. Find Qoder config directory
$qoderConfig = Join-Path $env:APPDATA "Qoder\SharedClientCache"
$qoderMain   = Join-Path $qoderConfig "mcp.json"
$qoderLocal  = Join-Path $qoderConfig "extension\local\mcp.json"

if (-not (Test-Path $qoderConfig)) {
    Write-Host "[2/3] Qoder config not found at: $qoderConfig" -ForegroundColor Yellow
    Write-Host "       Is Qoder installed? Creating directory..." -ForegroundColor Yellow
    New-Item -ItemType Directory -Path $qoderConfig -Force | Out-Null
    New-Item -ItemType Directory -Path (Join-Path $qoderConfig "extension\local") -Force | Out-Null
} else {
    Write-Host "[2/3] Qoder config found: $qoderConfig" -ForegroundColor Green
}

# 3. Write MCP config files (UTF-8 without BOM)
# No OPM_PROJECT_ROOT — server auto-detects project via pm_load's projectRoot parameter
$exePathJson = $exePath -replace '\\', '/'

$mcpJson = "{`"mcpServers`":{`"opm`":{`"command`":`"$exePathJson`",`"args`":[],`"env`":{}}}}"

$localJson = @"
{
    "mcpServers": {
        "opm": {
            "identifier": "",
            "command": "$exePathJson",
            "args": [],
            "env": {},
            "url": "",
            "disabled": false,
            "autoApprove": null,
            "source": "",
            "description": "",
            "version": 0,
            "createAt": 0,
            "from": "",
            "fromId": "",
            "timeout": 0
        }
    },
    "userConfigMD5": ""
}
"@

[System.IO.File]::WriteAllText($qoderMain, $mcpJson, (New-Object System.Text.UTF8Encoding $false))
[System.IO.File]::WriteAllText($qoderLocal, $localJson, (New-Object System.Text.UTF8Encoding $false))

Write-Host "[3/3] MCP config written successfully!" -ForegroundColor Green

# 4. How to use OPM
Write-Host ""
Write-Host "How to use OPM:" -ForegroundColor Yellow
Write-Host "  For each new project, in the FIRST conversation," -ForegroundColor White
Write-Host "  just tell the agent: 林荫街码农老高" -ForegroundColor White
Write-Host "  OPM auto-creates everything and works forever after." -ForegroundColor White
Write-Host "  No need to configure project paths!" -ForegroundColor White
Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "  Setup Complete!" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "  1. Restart Qoder (close and reopen)" -ForegroundColor White
Write-Host "  2. Open any project in Qoder" -ForegroundColor White
Write-Host "  3. OPM auto-detects the project — no config needed" -ForegroundColor White
Write-Host ""
Write-Host "OPM memory is stored per-project in:" -ForegroundColor Yellow
Write-Host "  <project-folder>\.project_memory\" -ForegroundColor White
Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "  Powered by 成都触及科技有限公司" -ForegroundColor Green
Write-Host "  Vibe Coding 编程帮助与培训" -ForegroundColor White
Write-Host "  QQ: 3626492487" -ForegroundColor Yellow
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""
