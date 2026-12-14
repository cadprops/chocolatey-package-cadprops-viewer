$ErrorActionPreference = 'Stop'
$uninstallers = @(
  (Get-ItemProperty -Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*' -ErrorAction SilentlyContinue),
  (Get-ItemProperty -Path 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*' -ErrorAction SilentlyContinue)
) | Where-Object { $_.DisplayName -like 'CADProps Viewer*' } | Select-Object -ExpandProperty UninstallString -Unique
foreach ($u in $uninstallers) {
  $exe = ($u -replace '"','').Trim()
  if ($exe) {
    $args = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART'
    Start-ChocolateyProcessAsAdmin -ExeToRun $exe -Statements $args -ValidExitCodes @(0)
  }
}
