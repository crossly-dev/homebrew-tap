$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/crossly-dev/homebrew-tap/releases/download/crossly-buyer-v0.1.0/crossly-buyer-0.1.0-windows-x64.zip'
  checksum64     = 'a09ce7df182294fcb1395afa423e697acc813e8c79fd6b934f829cf142149580'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
