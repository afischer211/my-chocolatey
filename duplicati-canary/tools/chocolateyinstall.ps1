$ErrorActionPreference = 'Stop'
$packageName    = 'duplicati'
$version        = '2.4.2.100-canary'
$toolsDir       = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url            = ''
$checksum       = ''
$url64          = 'https://github.com/duplicati/duplicati/releases/download/v2.4.2.100_canary_2026-12-12/duplicati-2.4.2.100_canary_2026-12-12-win-x64-gui.msi'
$checksum64     = '2BDE94F05D5B3E711323EA64ADAA6A260D04E57F2F223A748046629E69FEC81F'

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

