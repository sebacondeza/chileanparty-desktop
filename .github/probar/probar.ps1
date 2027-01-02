# Instala el juego y lo abre: limpio, con un parche puesto que baja otro encima, y otra vez para ver que el nuevo quedó. Deja todo en visto/.
$ErrorActionPreference = 'Stop'
New-Item -ItemType Directory -Force visto | Out-Null
$v = (Resolve-Path visto).Path -replace '\\', '/'
$datos = "$env:APPDATA\Godot\app_userdata\Chilean Party"
$srv = Start-Process python -ArgumentList '.github/instalador/servidor.py paquete 8123 300' -PassThru -WindowStyle Hidden; Start-Sleep 2
$i = Start-Process ./Instalar-prueba.exe -ArgumentList "/VERYSILENT /SUPPRESSMSGBOXES /LOG=$v/instalador.log /origen=http://127.0.0.1:8123/juego.ini /version=http://127.0.0.1:8123/no" -Wait -PassThru
Stop-Process $srv; Remove-Item Instalar-prueba.exe
$exe = "$env:LOCALAPPDATA\Programs\Chilean Party\ChileanParty.exe"
if (-not (Test-Path $exe)) { $exe = "$env:ProgramFiles\Chilean Party\ChileanParty.exe" }
"instalador : $($i.ExitCode), en $exe" | Tee-Object visto/resumen.txt
Get-ChildItem (Split-Path $exe) | Out-String | Add-Content visto/resumen.txt
"acceso directo : $(Test-Path "$([Environment]::GetFolderPath('Desktop'))\Chilean Party.lnk")" | Add-Content visto/resumen.txt
$web = Start-Process python -ArgumentList '-m http.server 8000 -d .github/probar' -PassThru -WindowStyle Hidden
function Abre($nombre, $antes, $juego, $tope) {
  $t = Get-Date
  $p = Start-Process $exe -ArgumentList "$antes --audio-driver Dummy --log-file $v/$nombre.log -- $juego" -PassThru -RedirectStandardOutput "visto/$nombre.txt" -RedirectStandardError "visto/$nombre.err"
  $null = $p.Handle
  if (-not $p.WaitForExit($tope * 1000)) { $p.Kill(); $p.WaitForExit(); $c = 'cortado por tiempo' } else { $c = $p.ExitCode }
  "$nombre : $c, $([int]((Get-Date) - $t).TotalSeconds) s" | Tee-Object -Append visto/resumen.txt
}
$video = '--rendering-driver d3d12 --resolution 960x600'
Abre 'limpio' "$video" '' 90
Get-ChildItem $datos | Out-String | Add-Content visto/resumen.txt
Copy-Item .github/probar/10.pck "$datos/parche.pck"
Copy-Item .github/probar/10.json "$datos/parche.json"
$local = 'actualiza=http://localhost:8000/version.json'
Abre 'baja' "$video" "$local baja=1 seg=25,45 fotos=$v/baja" 240
Abre 'nuevo' "$video" "$local seg=30 fotos=$v/nuevo" 240
Abre 'tablero' "$video" "$local ir=partida cpu=1 mapa=algarrobo seg=60,100 fotos=$v/tablero" 300
Abre 'kart' "$video" "$local ir=practica mg=kartalg cpu=1 seg=60,90 fotos=$v/kart" 300
Stop-Process $web -ErrorAction SilentlyContinue
Get-Content visto/resumen.txt
$t = (Get-Content visto/baja.txt, visto/nuevo.txt -Raw) -join "`n"
if ($t -notmatch 'numero=15 base=14 webrtc=true' -or $t -notmatch 'quedo: Listo' -or $t -notmatch 'numero=16 base=14') { throw 'La actualización no funcionó' }
