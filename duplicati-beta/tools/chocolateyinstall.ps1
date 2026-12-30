$ErrorActionPreference = 'Stop'
$packageName    = 'duplicati'
$version        = '2.4.2.2-beta'
$toolsDir       = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url            = ''
$checksum       = ''
$url64          = 'https://github.com/duplicati/duplicati/releases/download/v2.4.2.2_beta_2026-12-30/duplicati-2.4.2.2_beta_2026-12-30-win-x64-gui.msi'
$checksum64     = '68F375926279C32E7CF4FC84EE27013EF95032958D6992B4B8364CE95838EA32'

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

