$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/crossly-dev/homebrew-tap/releases/download/crossly-v0.2.0/crossly-0.2.0-windows-x64.zip'
  checksum64     = 'b366d0b8d9055cb6c19a3b428b0345855b91a998243f48c42e807be6a2915011'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
