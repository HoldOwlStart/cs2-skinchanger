param([string]$Password = "cs2skin")

$root = Split-Path $PSScriptRoot -Parent
$out  = Join-Path $root "dist"
New-Item -ItemType Directory -Force -Path $out | Out-Null

$stage = Join-Path $env:TEMP ("pack-" + [guid]::NewGuid().ToString("n"))
New-Item -ItemType Directory -Force -Path $stage | Out-Null
Copy-Item (Join-Path $root "docs") (Join-Path $root "config") $stage -Recurse

$archive = Join-Path $out "CS2_skinchanger_1.6.0.zip"
if (Test-Path $archive) { Remove-Item $archive }

if ($archive.EndsWith(".zip")) {
  Compress-Archive -Path (Join-Path $stage "*") -DestinationPath $archive
} else {
  & "C:\Program Files\WinRAR\Rar.exe" a -r -hp"$Password" $archive (Join-Path $stage "*") | Out-Null
}

Remove-Item $stage -Recurse -Force
Write-Host ("packed {0} {1}" -f $archive, ((Get-Item $archive).Length))
