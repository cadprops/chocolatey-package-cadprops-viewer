$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = 'https://downloads.cadprops.com/CADProps-Viewer-1.2.2-x64-Setup.exe'
  checksum64     = 'bd2775ff7fb91c3c0320cf999af171b61e7e132473cdf115115e1277cab9c918'
  checksumType64 = 'sha256'
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP- /LOG="{0}\cadprops-viewer-install.log"' -f $env:TEMP
  validExitCodes = @(0)
  softwareName   = 'CADProps Viewer*'
}

Install-ChocolateyPackage @packageArgs
