$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = 'https://github.com/crossly-dev/crossly-releases/releases/download/desktop-v0.1.1/Crossly_0.1.1_x64-setup.exe'
  checksum64     = '24d63ba031e00bf7124faa21e1d414a82644c16c40ab07eb3b505f447d00d1fe'
  checksumType64 = 'sha256'
  silentArgs     = '/S'
  validExitCodes = @(0)
  softwareName   = 'Crossly'
}

Install-ChocolateyPackage @packageArgs
