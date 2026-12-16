$ErrorActionPreference = 'Stop'
$packageName    = 'duplicati'
$version        = '2.4.2.1-beta'
$toolsDir       = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url            = ''
$checksum       = ''
$url64          = 'https://github.com/duplicati/duplicati/releases/download/v2.4.2.1_beta_2026-12-16/duplicati-2.4.2.1_beta_2026-12-16-win-x64-gui.msi'
$checksum64     = '43503AC7660A4FB2D650FA9D1880110B5F90BF1BC3DC07AD3EC3E3EC1C1BF951'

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

