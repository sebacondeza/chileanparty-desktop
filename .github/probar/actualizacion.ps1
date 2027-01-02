# Instala lo vigente en GitHub con el instalador de la gente (en silencio) y el version.json nuevo servido aquí; después abre el juego y saca fotos de la pantalla.
$ErrorActionPreference = 'Stop'
New-Item -ItemType Directory -Force visto | Out-Null; $v = (Resolve-Path visto).Path
$datos = "$env:APPDATA\Godot\app_userdata\Chilean Party"; $num = (Get-Content version.json -Raw | ConvertFrom-Json).numero
$web = Start-Process python -ArgumentList '-m http.server 8123 --bind 127.0.0.1 -d web' -PassThru -WindowStyle Hidden
Invoke-WebRequest "https://github.com/$env:GITHUB_REPOSITORY/releases/latest/download/ChileanParty-Instalar.exe" -OutFile instala.exe
$i = Start-Process ./instala.exe -ArgumentList "/VERYSILENT /SUPPRESSMSGBOXES /LOG=$v\instalador.log /version=http://127.0.0.1:8123/version.json" -Wait -PassThru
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
Abre 'kingegg' 'ir=practica mg=kingegg cpu=1' @(60, 40)
Stop-Process $web -ErrorAction SilentlyContinue
if (-not (Test-Path "$datos\parche.pck")) { throw 'El juego botó el parche' }
$mal = Select-String -Path visto/*.log -Pattern 'SCRIPT ERROR|Parse Error'; $mal | Out-String | Tee-Object -Append visto/resumen.txt
if ($mal) { throw 'Hay errores del juego' }
