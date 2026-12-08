# =====================================================================
#  加美兰乐器展馆 · 模型数据生成脚本
#  ---------------------------------------------------------------------
#  作用：把 models\ 下的 .glb 转成 base64 的 *_data.js（供 index.html 双击运行）
#  用法：
#    1. 把新的 GLB 放进 models\ 目录（沿用现有命名或改下面 $models 列表）
#    2. 双击运行本脚本（右键 → 使用 PowerShell 运行）
#    3. 若新增了乐器，打开 index.html，在 STAGES 里配好 dataVar（变量名）
# =====================================================================

$base = $PSScriptRoot
$utf8 = New-Object System.Text.UTF8Encoding($false)

# 模型列表：var = 全局变量名，file = models 目录下的 glb 文件名
# ★ 新增乐器：在这里加一行，然后到 index.html 的 STAGES 里填同样的 dataVar
$models = @(
    @{ var = 'KENDANG_GLB_B64'; file = 'kendang.glb' },
    @{ var = 'GONG_GLB_B64';    file = 'gong.glb' }
)

foreach ($m in $models) {
    $glb = Join-Path $base "models\$($m.file)"
    if (-not (Test-Path $glb)) {
        Write-Host "跳过：找不到 $glb"
        continue
    }
    $b64 = [Convert]::ToBase64String([IO.File]::ReadAllBytes($glb))
    $name = $m.var.Replace('_GLB_B64', '').ToLower()
    $out = Join-Path $base "$($name)_data.js"
    [IO.File]::WriteAllText($out, "window.$($m.var)='$b64';", $utf8)
    $mb = [math]::Round((Get-Item $out).Length / 1MB, 2)
    Write-Host "已生成 $out ($mb MB)"
}

Write-Host "完成。双击 index.html 即可查看。"
