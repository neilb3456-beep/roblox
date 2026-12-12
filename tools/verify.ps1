# Repeatable local project verification. Studio Play tests are separate.
$ErrorActionPreference = 'Stop'
$projectRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$pythonCommand = Get-Command python -ErrorAction SilentlyContinue
if (-not $pythonCommand) {
    Write-Error 'Python is unavailable. Project mapping/source checks are BLOCKED.'
    exit 2
}
& $pythonCommand.Source (Join-Path $PSScriptRoot 'verify_project.py')
exit $LASTEXITCODE
