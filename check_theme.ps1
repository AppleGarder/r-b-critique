$ErrorActionPreference = 'Stop'
$blog = $PSScriptRoot
Set-Location $blog
Write-Output ("Blog: " + $blog)
Write-Output "=== themes/PaperMod/.git ==="
$tg = Join-Path $blog 'themes\PaperMod\.git'
if (Test-Path $tg) {
    Write-Output 'EXISTS (dir or file)'
    $item = Get-Item $tg
    Write-Output ("Type: " + $item.PSIsContainer)
} else {
    Write-Output 'NOT_EXISTS'
}
Write-Output "=== ls themes ==="
Get-ChildItem (Join-Path $blog 'themes') | Select-Object Name