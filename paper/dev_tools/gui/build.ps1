[CmdletBinding()]
param(
    [string]$PaperLibraries = $env:PAPER_LIBRARIES,
    [string]$CatalogPath,
    [string]$JdkHome,
    [switch]$CheckOnly,
    [switch]$ForceRebuild
)
$ErrorActionPreference = 'Stop'
if ($CheckOnly -and $ForceRebuild) { throw 'Choose -CheckOnly or -ForceRebuild.' }
if (-not $PaperLibraries -or -not (Test-Path -LiteralPath $PaperLibraries -PathType Container)) {
    throw 'Supply -PaperLibraries pointing to the libraries directory of a Paper 1.21.4 installation.'
}
if (-not $CatalogPath) {
    $CatalogPath = Join-Path $PSScriptRoot '../shop_catalog.json'
    if (-not (Test-Path -LiteralPath $CatalogPath -PathType Leaf)) {
        $CatalogPath = Join-Path $PSScriptRoot '../src/shop_catalog.json'
    }
}
$CatalogPath = (Resolve-Path -LiteralPath $CatalogPath).Path
$libraryJars = @(Get-ChildItem -LiteralPath $PaperLibraries -Filter '*.jar' -File -Recurse)
if (-not ($libraryJars | Where-Object { $_.Name -like 'paper-api-1.21.4*.jar' })) {
    throw 'The supplied libraries do not contain the Paper 1.21.4 API.'
}
$dependencies = ($libraryJars.FullName -join [IO.Path]::PathSeparator)
$serverJar = Join-Path (Split-Path (Resolve-Path $PaperLibraries).Path) 'versions/1.21.4/paper-1.21.4.jar'
$dependencies += [IO.Path]::PathSeparator + (Resolve-Path -LiteralPath $serverJar).Path
function JdkTool([string]$name) {
    if ($JdkHome) { return (Resolve-Path -LiteralPath (Join-Path $JdkHome "bin/$name.exe")).Path }
    return (Get-Command ($name + '.exe') -ErrorAction Stop).Source
}
$javac = JdkTool 'javac'
$java = JdkTool 'java'
$jar = JdkTool 'jar'
$mainSources = @(Get-ChildItem -LiteralPath (Join-Path $PSScriptRoot 'src/main/java') -File -Filter '*.java' -Recurse)
$testSources = @(Get-ChildItem -LiteralPath (Join-Path $PSScriptRoot 'src/test/java') -File -Filter '*.java' -Recurse)
$resources = @(Get-ChildItem -LiteralPath (Join-Path $PSScriptRoot 'src/main/resources') -File |
    Where-Object { $_.Name -in 'plugin.yml','config.yml' -or $_.Name -like 'fungus-*.bin' })
foreach ($required in 'plugin.yml','config.yml') {
    if ($required -notin $resources.Name) { throw "Missing resource: $required" }
}
$result = Join-Path $PSScriptRoot 'build/MineTideShop.jar'
$receipt = "$result.inputs.json"

# Reuse only a tested artifact built from the same inputs. Keep classpath order.
function Get-InputDigest {
    $files = @($PSCommandPath, $CatalogPath, $javac, $java, $jar, $serverJar) +
        $libraryJars.FullName + $mainSources.FullName + $testSources.FullName + $resources.FullName
    $lines = foreach ($file in $files) {
        $path = [IO.Path]::GetFullPath($file)
        if ($path.StartsWith($PSScriptRoot + [IO.Path]::DirectorySeparatorChar)) {
            $path = $path.Substring($PSScriptRoot.Length + 1)
        }
        "$path|$((Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash)"
    }
    $sha = [Security.Cryptography.SHA256]::Create()
    try {
        [BitConverter]::ToString($sha.ComputeHash([Text.Encoding]::UTF8.GetBytes(($lines -join "`n")))).Replace('-', '')
    } finally { $sha.Dispose() }
}
$digest = Get-InputDigest
$reason = 'no previous successful build record'
if (Test-Path -LiteralPath $receipt -PathType Leaf) {
    try {
        $last = Get-Content -LiteralPath $receipt -Raw -Encoding UTF8 | ConvertFrom-Json
        if ($last.inputs -ne $digest) { $reason = 'build inputs changed' }
        elseif (-not (Test-Path -LiteralPath $result -PathType Leaf)) { $reason = 'jar missing' }
        elseif ($last.jar -ne (Get-FileHash -LiteralPath $result -Algorithm SHA256).Hash) { $reason = 'jar changed' }
        else { $reason = $null }
    } catch { $reason = 'unreadable build record' }
}
if (-not $ForceRebuild -and -not $reason) {
    Write-Output "Up to date (BridgeTest previously passed): $result"
    return
}
if ($CheckOnly) { Write-Output "Build needed: $reason"; return }
$builtReason = if ($ForceRebuild) { 'forced' } else { $reason }
Write-Output "Building: $builtReason"
$tempRoot = [IO.Path]::GetFullPath([IO.Path]::GetTempPath()).TrimEnd('\','/')
$stagePath = Join-Path $tempRoot ('minetide-shop-build-' + [Guid]::NewGuid().ToString('N'))
$stage = (New-Item -ItemType Directory -Path $stagePath).FullName
[void][IO.Directory]::CreateDirectory((Join-Path $PSScriptRoot 'build'))
$classes = [IO.Directory]::CreateDirectory((Join-Path $stage 'main')).FullName
$tests = [IO.Directory]::CreateDirectory((Join-Path $stage 'test')).FullName
function RunJdk([string]$executable, [string[]]$arguments) {
    $argumentFile = Join-Path $stage 'arguments.txt'
    $quoted = @($arguments | ForEach-Object { '"' + $_.Replace('\','/').Replace('"','\"') + '"' })
    [IO.File]::WriteAllLines($argumentFile, [string[]]$quoted, [Text.UTF8Encoding]::new($false))
    & $executable ('@' + $argumentFile)
    if ($LASTEXITCODE -ne 0) { throw "$executable exited with status $LASTEXITCODE" }
}
try {
    RunJdk $javac (@('--release','21','-encoding','UTF-8','-proc:none','-classpath',$dependencies,'-d',$classes) + $mainSources.FullName)
    Copy-Item -LiteralPath $resources.FullName -Destination $classes
    Copy-Item -LiteralPath $CatalogPath -Destination (Join-Path $classes 'shop_catalog.json')
    $testPath = $classes + [IO.Path]::PathSeparator + $dependencies
    RunJdk $javac (@('--release','21','-encoding','UTF-8','-proc:none','-classpath',$testPath,'-d',$tests) + $testSources.FullName)
    RunJdk $java @('-classpath',($tests + [IO.Path]::PathSeparator + $testPath),'net.minetide.shop.BridgeTest')
    $stagedJar = Join-Path $stage 'MineTideShop.jar'
    $manifest = Join-Path $stage 'MANIFEST.MF'
    [IO.File]::WriteAllText($manifest, "Manifest-Version: 1.0`npaperweight-mappings-namespace: mojang`n`n")
    RunJdk $jar @('--create','--file',$stagedJar,'--manifest',$manifest,'-C',$classes,'.')
    if ((Get-InputDigest) -ne $digest) { throw 'Build inputs changed during compilation. Retry the build.' }
    Copy-Item -LiteralPath $stagedJar -Destination $result -Force
    [ordered]@{ inputs = $digest; jar = (Get-FileHash -LiteralPath $stagedJar -Algorithm SHA256).Hash } |
        ConvertTo-Json | Set-Content -LiteralPath $receipt -Encoding UTF8
    Write-Output "Built $result"
}
finally {
    $resolved = [IO.Path]::GetFullPath($stage)
    if ([IO.Path]::GetDirectoryName($resolved) -eq $tempRoot -and
        [IO.Path]::GetFileName($resolved) -match '^minetide-shop-build-[a-f0-9]{32}$') {
        Remove-Item -LiteralPath $resolved -Recurse -Force
    }
}

