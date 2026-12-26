$ErrorActionPreference = 'Stop'
$packageName    = 'duplicati'
$version        = '2.4.2.102-canary'
$toolsDir       = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url            = ''
$checksum       = ''
$url64          = 'https://github.com/duplicati/duplicati/releases/download/v2.4.2.102_canary_2026-12-26/duplicati-2.4.2.102_canary_2026-12-26-win-x64-gui.msi'
$checksum64     = '12461BAD0F99E3C24B4BC7BA030DEEF2ECE1D3AB1D56A7C934317539D047573C'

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

