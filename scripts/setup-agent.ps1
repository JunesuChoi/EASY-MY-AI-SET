param (
    [Parameter(Mandatory=$false)]
    [string]$ProjectDir = $PSScriptRoot,
    
    [Parameter(Mandatory=$false)]
    [switch]$Link = $true
)

$MasterDir = (Get-Item $PSScriptRoot).Parent.FullName
$AgentDir = Join-Path $ProjectDir ".agents"
$SkillsSource = Join-Path $MasterDir ".agents\skills"
$WorkflowsSource = Join-Path $MasterDir ".agents\workflows"

Write-Host "🚀 EASY MY AI SET - Setup Starting..." -ForegroundColor Cyan
Write-Host "📍 Target: $ProjectDir"

# Create .agents directory if not exists
if (-not (Test-Path $AgentDir)) {
    New-Item -ItemType Directory -Path $AgentDir -Force | Out-Null
}

function Sync-Folder {
    param($Source, $DestName)
    $DestPath = Join-Path $AgentDir $DestName
    
    if (Test-Path $DestPath) {
        Write-Host "⚠️  $DestName already exists. Skipping..." -ForegroundColor Yellow
        return
    }

    if ($Link) {
        try {
            New-Item -ItemType SymbolicLink -Path $DestPath -Value $Source -ErrorAction Stop | Out-Null
            Write-Host "✅ Linked $DestName (Symlink)" -ForegroundColor Green
        } catch {
            Write-Host "❌ Symlink failed (Permission?). Falling back to Copy..." -ForegroundColor Yellow
            Copy-Item -Path $Source -Destination $DestPath -Recurse -Force
            Write-Host "✅ Copied $DestName" -ForegroundColor Green
        }
    } else {
        Copy-Item -Path $Source -Destination $DestPath -Recurse -Force
        Write-Host "✅ Copied $DestName" -ForegroundColor Green
    }
}

# Sync Skills and Workflows
Sync-Folder -Source $SkillsSource -DestName "skills"
Sync-Folder -Source $WorkflowsSource -DestName "workflows"

Write-Host "`n✨ Setup Complete! Your AI Agent is now powered by EASY MY AI SET." -ForegroundColor Cyan
Write-Host "🔍 Next Steps:"
Write-Host "1. Check .agents/skills for available capabilities."
Write-Host "2. Add MCP configs from $(Join-Path $MasterDir 'mcps') to your tool settings."
Write-Host "3. Restart your AI Assistant to apply changes."
