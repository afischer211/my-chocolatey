$ErrorActionPreference = 'Stop'
$packageName    = 'duplicati'
$version        = '2.4.2.101-canary'
$toolsDir       = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url            = ''
$checksum       = ''
$url64          = 'https://github.com/duplicati/duplicati/releases/download/v2.4.2.101_canary_2026-12-18/duplicati-2.4.2.101_canary_2026-12-18-win-x64-gui.msi'
$checksum64     = 'A6D704D3AA1DB679BA1ACF16A0B95F75288692E17E9D1D120DAAB1D76631893D'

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

