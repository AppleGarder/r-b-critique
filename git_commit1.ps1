$ErrorActionPreference = 'Stop'
$blog = $PSScriptRoot
Set-Location $blog

$git = 'C:\Users\Administrator\.coze\runtimes\desktop-runtime\current\bin\git.cmd'

# 临时身份（后续注册 GitHub 后会替换为真实身份）
& $git config user.name "blog-author"
& $git config user.email "blog-author@example.com"

Write-Output '=== 暂存所有文件 ==='
& $git add -A
Write-Output '=== 查看暂存概况 ==='
$st = & $git status --short
Write-Output ("staged lines: " + ($st.Count))

Write-Output '=== 提交 ==='
& $git commit -m "Initial blog site: Hugo + PaperMod with first post"