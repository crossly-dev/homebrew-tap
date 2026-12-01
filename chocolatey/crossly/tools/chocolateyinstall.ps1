$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/crossly-dev/homebrew-tap/releases/download/crossly-v0.3.2/crossly-0.3.2-windows-x64.zip'
  checksum64     = 'f95e0333c56751cc4919ca9c60f3f7fbf846fa866421983064bd1879a6fae438'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
