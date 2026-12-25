# 高等数学前四章版构建脚本（Windows PowerShell）
# 用法：在项目目录下右键「使用 PowerShell 运行」，或执行
#       powershell -ExecutionPolicy Bypass -File .\build-short.ps1
# 说明：本机 TeX 在系统默认 TEMP 下可能无法写文件，故把 TEMP 指到项目内 _build\tmp。

$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $here

$tmp = Join-Path $here '_build\tmp'
New-Item -ItemType Directory -Force -Path $tmp | Out-Null
$env:TMP = $tmp
$env:TEMP = $tmp
$env:TMPDIR = $tmp

$tex = '高等数学-前四章.tex'
$pdf = '高等数学-前四章.pdf'

function Invoke-XeLaTeXPass {
    param([int]$Pass)
    Write-Host ("==> 第 {0} 遍编译……" -f $Pass)
    & xelatex -interaction=nonstopmode -halt-on-error -file-line-error $tex
    if ($LASTEXITCODE -ne 0) {
        Write-Host ("编译在第 {0} 遍失败，请查看 {1}.log。" -f $Pass, [IO.Path]::GetFileNameWithoutExtension($tex))
        exit 1
    }
}

# 三遍：第一遍生成辅助文件，后两遍稳定目录、交叉引用与页码。
Invoke-XeLaTeXPass 1
Invoke-XeLaTeXPass 2
Invoke-XeLaTeXPass 3

if (-not (Test-Path $pdf)) {
    Write-Host '==> 未生成 PDF，请检查日志。'
    exit 1
}

$file = Get-Item $pdf
$pages = (Select-String -LiteralPath ($pdf -replace '\.pdf$', '.log') -Pattern 'Output written on .* \((\d+) pages?\)' |
    Select-Object -Last 1).Matches.Groups[1].Value
if ($pages) {
    Write-Host ("==> 完成：{0}（{1} 页，{2:N2} MB）" -f $file.FullName, $pages, ($file.Length / 1MB))
} else {
    Write-Host ("==> 完成：{0}（{1:N2} MB）" -f $file.FullName, ($file.Length / 1MB))
}
