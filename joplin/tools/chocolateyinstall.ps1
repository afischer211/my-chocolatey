$ErrorActionPreference = 'Stop'
$packageName  = 'joplin'
$version      = '3.7.27'
$url          = 'https://github.com/laurent22/joplin/releases/download/v3.7.27/Joplin-Setup-3.7.27.exe'
$checksum     = 'B05FC4B5655FF0710163901B6753AB2DFF85AFBBFA95462B447AFE0AC995F947'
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
