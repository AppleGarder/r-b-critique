$ErrorActionPreference = 'Stop'
$blog = $PSScriptRoot
Set-Location $blog

$git = 'C:\Users\Administrator\.coze\runtimes\desktop-runtime\current\bin\git.cmd'

Write-Output '=== 1. 从索引移除主题 gitlink ==='
& $git rm --cached themes/PaperMod
Write-Output '=== 2. 删除主题目录内的 .git 元数据（上游 GitHub 有完整副本，可随时恢复）==='
$tg = Join-Path $blog 'themes\PaperMod\.git'
if (Test-Path $tg) {
    Remove-Item -Recurse -Force $tg
    Write-Output 'removed themes/PaperMod/.git'
} else {
    Write-Output 'no .git found'
}
Write-Output '=== 3. 重新以普通目录添加主题 ==='
& $git add -A
Write-Output '=== 4. 检查暂存模式（160000=gitlink，100644=普通文件）==='
& $git ls-files -s themes/PaperMod | Select-Object -First 3
Write-Output '=== 5. 提交 ==='
& $git commit -m "Track PaperMod theme as regular files (not submodule)"