# Instala lo vigente en GitHub en silencio, con el version.json nuevo servido aquí; después abre el juego y saca fotos de la pantalla.
$ErrorActionPreference = 'Stop'
. ./.github/instalador/prueba.ps1; $v = (Resolve-Path visto).Path
$datos = "$env:APPDATA\Godot\app_userdata\Chilean Party"; $num = (Get-Content version.json -Raw | ConvertFrom-Json).numero
$sirve = Start-Process python -ArgumentList '-m http.server 8123 --bind 127.0.0.1 -d web' -PassThru -WindowStyle Hidden
# el instalador de la gente siempre mira el version.json publicado: se arma igual, pero de prueba, para que mire el nuevo
$iscc = "${env:ProgramFiles(x86)}\Inno Setup 6\ISCC.exe"; if (-not (Test-Path $iscc)) { choco install innosetup -y --no-progress | Select-Object -Last 3 }
& $iscc /Q /DPRUEBA /FChileanParty-Instalar .github\instalador\instalador.iss; if ($LASTEXITCODE) { throw 'No se armó el instalador' }
$ins = Get-ChildItem -Recurse -Filter ChileanParty-Instalar.exe | Select-Object -First 1
if ($ins.DirectoryName -ne (Get-Location).Path) { Copy-Item $ins.FullName . }
# con ventana, para ver el nombre de la versión; se cierra y sigue en silencio
$p = Abre 'ventana.log'; $h = Ventana; Start-Sleep 8; Foto $h 'instalador-1'; Mouse $h 150 520 $true; Start-Sleep 6; Foto $h 'instalador-2'; Get-Process ChileanParty-Instalar* | Stop-Process -Force; Start-Sleep 2
$i = Start-Process $ins.FullName -ArgumentList "/origen=http://127.0.0.1:8123/juego.ini /VERYSILENT /SUPPRESSMSGBOXES /LOG=$v\instalador.log /version=http://127.0.0.1:8123/version.json" -Wait -PassThru
$exe = "$env:LOCALAPPDATA\Programs\Chilean Party\ChileanParty.exe"; if (-not (Test-Path $exe)) { $exe = "$env:ProgramFiles\Chilean Party\ChileanParty.exe" }
"instalador : $($i.ExitCode), en $exe" | Tee-Object visto/resumen.txt
Get-ChildItem $datos | Out-String | Tee-Object -Append visto/resumen.txt; Get-Content "$datos\parche.json" | Tee-Object -Append visto/resumen.txt
if ((Get-Content "$datos\parche.json" -Raw | ConvertFrom-Json).numero -ne $num) { throw 'El instalador no dejó el parche' }
Add-Type -AssemblyName System.Windows.Forms, System.Drawing
function Foto($n) { $b = [Windows.Forms.Screen]::PrimaryScreen.Bounds; $m = New-Object Drawing.Bitmap $b.Width, $b.Height; [Drawing.Graphics]::FromImage($m).CopyFromScreen(0, 0, 0, 0, $m.Size); $m.Save("$v\$n.png") }
function Abre($nombre, $juego, $seg) {
  $p = Start-Process $exe -ArgumentList "--rendering-driver d3d12 --resolution 960x600 --audio-driver Dummy --log-file $v\$nombre.log -- actualiza=http://127.0.0.1:8123/version.json $juego" -PassThru
  $null = $p.Handle
  foreach ($s in $seg) { Start-Sleep $s; if ($p.HasExited) { throw "$nombre : se cerró solo, $($p.ExitCode)" }; Foto "$nombre-$s" }
  $p.Kill(); $p.WaitForExit(); "$nombre : anduvo" | Tee-Object -Append visto/resumen.txt
}
Abre 'inicio' '' @(45, 10)
Abre 'ruleta' 'ir=practica mg=ruleta cpu=1' @(60, 40)
Stop-Process $sirve -ErrorAction SilentlyContinue
if (-not (Test-Path "$datos\parche.pck")) { throw 'El juego botó el parche' }
$mal = Select-String -Path visto/*.log -Pattern 'SCRIPT ERROR|Parse Error'; $mal | Out-String | Tee-Object -Append visto/resumen.txt
if ($mal) { throw 'Hay errores del juego' }
