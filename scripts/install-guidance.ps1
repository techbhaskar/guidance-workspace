[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string] $Destination
)

$ErrorActionPreference = 'Stop'
$sourceRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path

if (-not [System.IO.Path]::IsPathRooted($Destination)) {
    throw 'Destination must be an absolute path.'
}

$destinationFullPath = [System.IO.Path]::GetFullPath($Destination)
$sourceFullPath = [System.IO.Path]::GetFullPath($sourceRoot)
if ($destinationFullPath.TrimEnd('\') -ieq $sourceFullPath.TrimEnd('\')) {
    throw 'Destination cannot be the guidance workspace itself.'
}

$destinationRoot = [System.IO.Path]::GetPathRoot($destinationFullPath)
if ($destinationFullPath.TrimEnd('\') -ieq $destinationRoot.TrimEnd('\')) {
    throw 'Destination must be a project directory, not a filesystem root.'
}

$items = @(
    'AGENTS.md',
    '.github\copilot-instructions.md',
    '.github\instructions',
    '.github\agents',
    '.agents\skills',
    'docs\coding-standards.md',
    'docs\definition-of-done.md'
)

$filesToCopy = @()
foreach ($item in $items) {
    $sourcePath = Join-Path $sourceFullPath $item
    if (-not (Test-Path -LiteralPath $sourcePath)) {
        throw "Expected guidance source does not exist: $sourcePath"
    }

    if ((Get-Item -LiteralPath $sourcePath).PSIsContainer) {
        $filesToCopy += Get-ChildItem -LiteralPath $sourcePath -File -Recurse
    }
    else {
        $filesToCopy += Get-Item -LiteralPath $sourcePath
    }
}

$copied = 0
$skipped = 0
foreach ($file in $filesToCopy) {
    $relativePath = $file.FullName.Substring($sourceFullPath.Length).TrimStart('\')
    $targetPath = Join-Path $destinationFullPath $relativePath

    if (Test-Path -LiteralPath $targetPath) {
        Write-Warning "Preserved existing file (not overwritten): $targetPath"
        $skipped++
        continue
    }

    if ($PSCmdlet.ShouldProcess($targetPath, 'Copy guidance file')) {
        $targetDirectory = Split-Path -Parent $targetPath
        if (-not (Test-Path -LiteralPath $targetDirectory)) {
            New-Item -ItemType Directory -Path $targetDirectory -Force | Out-Null
        }

        Copy-Item -LiteralPath $file.FullName -Destination $targetPath
        $copied++
    }
}

Write-Output "Guidance installation complete. Copied: $copied; preserved conflicts: $skipped."
