$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/crossly-dev/homebrew-tap/releases/download/crossly-buyer-v0.2.2/crossly-buyer-0.2.2-windows-x64.zip'
  checksum64     = '301c05dcd54179f2642b739666c28e158fcfea4093304bff9070790dc870eaf5'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
