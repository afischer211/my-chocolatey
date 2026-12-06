$ErrorActionPreference = 'Stop'
$packageName    = 'duplicati'
$version        = '2.4.2.0-beta'
$toolsDir       = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url            = ''
$checksum       = ''
$url64          = 'https://github.com/duplicati/duplicati/releases/download/v2.4.2.0_beta_2026-12-05/duplicati-2.4.2.0_beta_2026-12-05-win-x64-gui.msi'
$checksum64     = 'C0E54976A0CCCC6D6FACA8C79D0BDA71C67E8FAD690F0B85A05D11F9E34ABFD1'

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

