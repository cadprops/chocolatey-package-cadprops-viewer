# Chocolatey package: cadprops-viewer

Source for the [cadprops-viewer](https://community.chocolatey.org/packages/cadprops-viewer) Chocolatey package, which installs [CADProps Viewer](https://www.cadprops.com/desktop/) — an offline Windows CAD viewer for SolidWorks, CATIA, NX, Creo, Inventor, Solid Edge, STEP, IGES, STL, DXF and G-code files.

## Install

```powershell
choco install cadprops-viewer
```

## What the package does

`tools\chocolateyInstall.ps1` downloads the official vendor installer from `https://downloads.cadprops.com/` (the same file the product page download button redirects to) and verifies its SHA256 before running the Inno Setup installer with `/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-`. `tools\chocolateyUninstall.ps1` reads the uninstall string from the Windows uninstall registry and runs it silently. `tools\VERIFICATION.txt` records the installer URL, checksum and size for moderators.

## Updating for a new release

1. Download the new installer and compute `sha256sum`.
2. Update `version` in `cadprops-viewer.nuspec`, and `url64bit` / `checksum64` in `tools\chocolateyInstall.ps1` and `tools\VERIFICATION.txt`.
3. Pack and push: `choco pack` then `choco push cadprops-viewer.<version>.nupkg --source https://push.chocolatey.org/`.

## Notes

- Windows 10/11 x64 and the Microsoft Edge WebView2 runtime are required.
- The free tier covers STEP, IGES, STL, DXF and G-code; native CAD formats, measurement and export are part of the paid plan.
- The package is maintained by CADProps.
