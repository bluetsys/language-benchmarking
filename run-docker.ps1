param(
    [ValidateSet('docker', 'wslc')]
    [string]$Engine = $(if (Get-Command wslc -ErrorAction SilentlyContinue) { 'wslc' } else { 'docker' })
)

$ErrorActionPreference = 'Stop'
$dockerfile = Join-Path $PSScriptRoot 'dockerfile'
$targets = @(switch -Regex -File $dockerfile {
    '^FROM\s+\S+\s+AS\s+(?!base\s*$)([\w-]+)\s*$' { $Matches[1] }
})
$expectedSum = '5000000050000000'

Push-Location $PSScriptRoot
try {
    $results = [ordered]@{}
    foreach ($target in $targets) {
        $image = "language-benchmarking:${target}"
        Write-Host "Measuring $image"
        $lines = @(& $Engine run --rm --pull never $image)
        if ($LASTEXITCODE -ne 0) {
            throw "Benchmark failed for $image (exit $LASTEXITCODE)."
        }

        if ($lines.Count -ne 4 -or $lines[0].Trim() -ne '==========================' -or
            -not $lines[1].Trim() -or $lines[2].Trim() -ne $expectedSum) {
            throw "Unexpected output or incorrect sum from $image."
        }

        $seconds = 0.0
        $validTime = [double]::TryParse(
            $lines[3].Trim(),
            [System.Globalization.NumberStyles]::Float,
            [System.Globalization.CultureInfo]::InvariantCulture,
            [ref]$seconds
        )
        if (-not $validTime -or [double]::IsNaN($seconds) -or [double]::IsInfinity($seconds) -or $seconds -lt 0) {
            throw "Invalid elapsed time from $image."
        }

        $results[$target] = $lines
    }

    $resultDirectory = Join-Path $PSScriptRoot 'result'
    [void][System.IO.Directory]::CreateDirectory($resultDirectory)
    foreach ($target in $results.Keys) {
        $resultFile = Join-Path $resultDirectory "$target.txt"
        [System.IO.File]::WriteAllLines($resultFile, [string[]]$results[$target])
    }

    & node ./report/meage.js
    if ($LASTEXITCODE -ne 0) {
        throw "Report generation failed (exit $LASTEXITCODE)."
    }
} finally {
    Pop-Location
}
