$ErrorActionPreference = 'Stop'
$packageName    = 'duplicati'
$version        = '2.4.1.2'
$toolsDir       = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url            = 'https://github.com/duplicati/duplicati/releases/download/v2.4.1.2_stable_2026-11-30/duplicati-2.4.1.2_stable_2026-11-30-win-x86-gui.msi' 
$checksum       = '5DC6C9BD74B9CF28D01B9631BCE503CE8700986B12DB4D5BFDAD26A93EB2CEC2'
$url64          = 'https://github.com/duplicati/duplicati/releases/download/v2.4.1.2_stable_2026-11-30/duplicati-2.4.1.2_stable_2026-11-30-win-x64-gui.msi' 
$checksum64     = '37A2D505470D21EB288E77B71A2C48187DB728955C7A43074F75191E1296CBC3'

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'MSI'
  url            = $url
  url64bit       = $url64
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '/quiet /qn /norestart'
  softwareName   = 'Duplicati 2*'
  checksum       = $checksum 
  checksumType   = 'sha256' 
  checksum64     = $checksum64
  checksumType64 = 'sha256'
}

Install-ChocolateyPackage @packageArgs  
  
