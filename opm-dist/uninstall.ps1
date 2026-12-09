# OPM Uninstall Script
# Removes OPM MCP config from Qoder, optionally removes project memory
param(
    [bool]$RemoveMemory = $false
)

$ErrorActionPreference = "Stop"
Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "  OPM Project Memory - Uninstall" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# 1. Remove opm from mcp.json
$qoderConfig = Join-Path $env:APPDATA "Qoder\SharedClientCache"
$qoderMain   = Join-Path $qoderConfig "mcp.json"
$qoderLocal  = Join-Path $qoderConfig "extension\local\mcp.json"

if (Test-Path $qoderMain) {
    $mcpContent = Get-Content $qoderMain -Raw -Encoding UTF8 | ConvertFrom-Json
    if ($mcpContent.mcpServers -and $mcpContent.mcpServers.opm) {
        $mcpContent.mcpServers.PSObject.Properties.Remove("opm")
        $json = $mcpContent | ConvertTo-Json -Depth 10 -Compress
        [System.IO.File]::WriteAllText($qoderMain, $json, (New-Object System.Text.UTF8Encoding $false))
        Write-Host "[1/3] Removed opm from mcp.json" -ForegroundColor Green
    } else {
        Write-Host "[1/3] opm not found in mcp.json (already clean)" -ForegroundColor Yellow
    }
} else {
    Write-Host "[1/3] No mcp.json found" -ForegroundColor Yellow
}

# 2. Remove opm from extension/local/mcp.json
if (Test-Path $qoderLocal) {
    $localContent = Get-Content $qoderLocal -Raw -Encoding UTF8 | ConvertFrom-Json
    if ($localContent.mcpServers -and $localContent.mcpServers.opm) {
        $localContent.mcpServers.PSObject.Properties.Remove("opm")
        $json = $localContent | ConvertTo-Json -Depth 10
        [System.IO.File]::WriteAllText($qoderLocal, $json, (New-Object System.Text.UTF8Encoding $false))
        Write-Host "[2/3] Removed opm from extension/local/mcp.json" -ForegroundColor Green
    } else {
        Write-Host "[2/3] opm not found in local mcp.json (already clean)" -ForegroundColor Yellow
    }
} else {
    Write-Host "[2/3] No local mcp.json found" -ForegroundColor Yellow
}

# 3. Optionally remove project memory and AGENTS.md
if ($RemoveMemory) {
    Write-Host ""
    $projectPath = Read-Host "Enter project path to clean .project_memory and AGENTS.md (or Enter to skip)"
    if ($projectPath -and $projectPath.Trim() -ne "") {
        $memoryDir = Join-Path $projectPath.Trim() ".project_memory"
        if (Test-Path $memoryDir) {
            Remove-Item -Recurse -Force $memoryDir
            Write-Host "[3/3] Removed: $memoryDir" -ForegroundColor Green
        } else {
            Write-Host "[3/3] No .project_memory found at: $memoryDir" -ForegroundColor Yellow
        }
        $agentsFile = Join-Path $projectPath.Trim() "AGENTS.md"
        if (Test-Path $agentsFile) {
            Remove-Item -Force $agentsFile
            Write-Host "      Removed: $agentsFile" -ForegroundColor Green
        }
    } else {
        Write-Host "[3/3] Skipped memory removal" -ForegroundColor Yellow
    }
} else {
    Write-Host "[3/3] Keeping project memory (use option 2 to also remove)" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "  Uninstall Complete!" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "  1. Restart Qoder (close and reopen)" -ForegroundColor White
Write-Host "  2. OPM will no longer appear in MCP settings" -ForegroundColor White
Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "  Powered by 成都触及科技有限公司" -ForegroundColor Green
Write-Host "  Vibe Coding 编程帮助与培训" -ForegroundColor White
Write-Host "  QQ: 3626492487" -ForegroundColor Yellow
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""
