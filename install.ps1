# install.ps1

$packages = @(
  @{
    Name = "7-Zip"
    WingetId = "7zip.7zip"
    Selected = $false
  }
  @{
    Name = "Google Chrome"
    WingetId = "Google.Chrome"
    Selected = $false
  }
  @{
    Name = "AnyDesk"
    WingetId = "AnyDesk.AnyDesk"
    Selected = $false
  }
  @{
    Name = "MS Visual C++ Redist v14"
    WingetId = "Microsoft.VCRedist.2015+.x64"
    Selected = $false
  }
)

function Select-Packages {
  param (
    [array]$Packages
  )

  $currentIndex = 0

  while ($true) {
    Clear-Host
    Write-Host "Selecciona los programas a instalar" -ForegroundColor Cyan
    Write-Host "Usa ↑ ↓ para moverte, SPACE para seleccionar, ENTER para continuar"
    Write-Host ""

    for ($i = 0; $i -lt $Packages.Count; $i++) {
      $cursor = if ($i -eq $currentIndex) { ">" } else { " " }
      $checked = if ($Packages[$i].Selected) { "x" } else { " " }

      Write-Host "$cursor [$checked] $($Packages[$i].Name)"
    }

    $key = [Console]::ReadKey($true)

    switch ($key.Key) {
      "UpArrow" {
        if ($currentIndex -gt 0) {
          $currentIndex--
        }
      }

      "DownArrow" {
        if ($currentIndex -lt ($Packages.Count - 1)) {
          $currentIndex++
        }
      }

      "Spacebar" {
        $Packages[$currentIndex].Selected = -not $Packages[$currentIndex].Selected
      }

      "Enter" {
        return $Packages | Where-Object { $_.Selected -eq $true }
      }
    }
  }
}

$selectedPackages = Select-Packages -Packages $packages

Clear-Host
Write-Host "Programas Seleccionados:" -ForgroundColor Green

foreach ($package in $selectedPackages) {
  Write-Host "- $($package.Name)"
}