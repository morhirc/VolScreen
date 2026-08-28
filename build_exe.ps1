$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$src = Join-Path $here 'VolScreenLauncher.cs'
$out = Join-Path $here 'VolScreen.exe'

$cscCandidates = @(
    "$env:WINDIR\Microsoft.NET\Framework64\v4.0.30319\csc.exe",
    "$env:WINDIR\Microsoft.NET\Framework\v4.0.30319\csc.exe"
)

$csc = $cscCandidates | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $csc) {
    [System.Windows.Forms.MessageBox]::Show(
        ".NET Framework の C# コンパイラ(csc.exe)が見つかりませんでした。",
        "VolScreen EXE Build"
    ) | Out-Null
    exit 1
}

$icon = Join-Path $here 'VolScreen.ico'
& $csc /nologo /target:winexe /optimize+ /reference:System.Windows.Forms.dll /win32icon:"$icon" /out:"$out" "$src"

if ($LASTEXITCODE -ne 0 -or -not (Test-Path $out)) {
    throw "EXEの作成に失敗しました。"
}

[System.Windows.Forms.MessageBox]::Show(
    "VolScreen.exe を作成しました。",
    "VolScreen EXE Build"
) | Out-Null
