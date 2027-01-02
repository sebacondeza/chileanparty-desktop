# empaca.ps1 <carpeta del juego> <base> <nombre> <url>: deja en paquete/ las partes que baja el instalador y su juego.ini
param($juego, $base, $nombre, $url)
$ErrorActionPreference = 'Stop'
New-Item -ItemType Directory -Force paquete | Out-Null; $d = (Resolve-Path paquete).Path
Push-Location $juego; 7z a -mx=5 -md=64m -mmt=4 -v95m "$d\juego.7z" * | Select-Object -Last 4; if ($LASTEXITCODE) { throw '7z falló' }; Pop-Location
python .github/instalador/empaca.py paquete $base $nombre (Get-ChildItem $juego -Recurse -File | Measure-Object Length -Sum).Sum $url
Get-Content paquete/juego.ini
