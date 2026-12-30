$ErrorActionPreference = 'Stop'

# The installer is per-user (NSIS, HKCU). 'Crossly' is matched exactly, so Crossly Markets, World and Studio are left alone.
[array]$keys = Get-UninstallRegistryKey -SoftwareName 'Crossly'

if ($keys.Count -eq 1) {
  $file = "$($keys[0].UninstallString)".Trim('"')
  Uninstall-ChocolateyPackage -PackageName $env:ChocolateyPackageName -FileType 'exe' -SilentArgs '/S' -ValidExitCodes @(0) -File $file
} elseif ($keys.Count -eq 0) {
  Write-Warning "$env:ChocolateyPackageName is already uninstalled."
} else {
  Write-Warning "$($keys.Count) matches found; nothing was uninstalled. Remove Crossly from Settings > Apps."
  $keys | ForEach-Object { Write-Warning "- $($_.DisplayName)" }
}
