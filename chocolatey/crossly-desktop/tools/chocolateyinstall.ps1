$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = 'https://github.com/crossly-dev/crossly-releases/releases/download/desktop-v0.1.4/Crossly_0.1.4_x64-setup.exe'
  checksum64     = '9926ab7802a296ca7918ea5ccb9415f0669929c6b15688312da0b880d380594e'
  checksumType64 = 'sha256'
  silentArgs     = '/S'
  validExitCodes = @(0)
  softwareName   = 'Crossly'
}

Install-ChocolateyPackage @packageArgs
