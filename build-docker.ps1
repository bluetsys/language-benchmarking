param(
    [ValidateSet('docker', 'wslc')]
    [string]$Engine = $(if (Get-Command wslc -ErrorAction SilentlyContinue) { 'wslc' } else { 'docker' })
)

$ErrorActionPreference = 'Stop'
$dockerfile = Join-Path $PSScriptRoot 'dockerfile'
$targets = @(switch -Regex -File $dockerfile {
    '^FROM\s+\S+\s+AS\s+(?!base\s*$)([\w-]+)\s*$' { $Matches[1] }
})

Push-Location $PSScriptRoot
try {
    foreach ($target in $targets) {
        $image = "language-benchmarking:${target}"
        Write-Host "Building $image"
        & $Engine build --file $dockerfile --target $target -t $image .
        if ($LASTEXITCODE -ne 0) {
            throw "Build failed for $image (exit $LASTEXITCODE)."
        }
    }
} finally {
    Pop-Location
}
