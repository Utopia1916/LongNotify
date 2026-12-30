#requires -Version 5.1
<#
    重新编译 LongNotify 与 SendTestToast。
    仅依赖 Windows 自带的 .NET Framework 4.x 编译器与 WinRT 元数据，不需要安装 SDK。
    编译前请先退出正在运行的 LongNotify，否则输出文件会被占用。
#>
$ErrorActionPreference = 'Stop'

$root = $PSScriptRoot
$framework = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319'
$csc = Join-Path $framework 'csc.exe'
$metadata = Join-Path $env:WINDIR 'System32\WinMetadata'

if (-not (Test-Path -LiteralPath $csc)) { throw "找不到 .NET Framework 编译器: $csc" }
if (-not (Test-Path -LiteralPath $metadata)) { throw "找不到 Windows WinRT 元数据: $metadata" }

$references = @(
    "/r:$framework\System.Windows.Forms.dll"
    "/r:$framework\System.Drawing.dll"
    "/r:$framework\System.Core.dll"
    "/r:$framework\System.Runtime.dll"
    "/r:$metadata\Windows.Foundation.winmd"
    "/r:$metadata\Windows.UI.winmd"
    "/r:$metadata\Windows.ApplicationModel.winmd"
    "/r:$metadata\Windows.Data.winmd"
)
$compilerOptions = @('/nologo', '/target:winexe', '/optimize+', '/platform:x64')

$longNotifySources = @(Get-ChildItem -LiteralPath (Join-Path $root 'src\LongNotify') -Filter '*.cs' |
    Sort-Object Name | ForEach-Object { $_.FullName })
$senderSource = Join-Path $root 'src\TestSender\Program.cs'

& $csc @compilerOptions @references "/out:$(Join-Path $root 'LongNotify.exe')" @longNotifySources
if ($LASTEXITCODE -ne 0) { throw "LongNotify 编译失败，退出码 $LASTEXITCODE" }

& $csc @compilerOptions @references "/out:$(Join-Path $root 'SendTestToast.exe')" $senderSource
if ($LASTEXITCODE -ne 0) { throw "SendTestToast 编译失败，退出码 $LASTEXITCODE" }

Get-ChildItem -LiteralPath $root -Filter '*.exe' |
    Select-Object Name, Length, LastWriteTime |
    Format-Table -AutoSize
