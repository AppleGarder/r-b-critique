$ErrorActionPreference = 'Stop'
$blog = $PSScriptRoot
Set-Location $blog
Write-Output ("Blog dir: " + $blog)

$git = 'C:\Users\Administrator\.coze\runtimes\desktop-runtime\current\bin\git.cmd'

Write-Output '=== 1. git init ==='
& $git init

Write-Output '=== 2. user config check ==='
$name = (& $git config user.name) -join ''
$email = (& $git config user.email) -join ''
Write-Output ("user.name = [" + $name + "]")
Write-Output ("user.email = [" + $email + "]")
if (-not $name) { Write-Output 'WARN_NAME_EMPTY' }
if (-not $email) { Write-Output 'WARN_EMAIL_EMPTY' }