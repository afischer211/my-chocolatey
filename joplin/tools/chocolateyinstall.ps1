$ErrorActionPreference = 'Stop'
$packageName  = 'joplin'
$version      = '3.7.28'
$url          = 'https://github.com/laurent22/joplin/releases/download/v3.7.28/Joplin-Setup-3.7.28.exe'
$checksum     = 'E041157BDBABE67CFD96D291F5A2A798FFD69086BD7D8655C2C853DE88EDD362'
$checksumType = 'sha256'

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'exe'
  softwareName   = 'Joplin*'
  silentArgs     = '/ALLUSERS=1 /S'
  validExitCodes = @(0)
  url            = $url
  url64bit       = $url
  checksum       = $checksum
  checksumType   = $checksumType
  checksum64     = $checksum
  checksumType64 = $checksumType
}

Install-ChocolateyPackage @packageArgs
