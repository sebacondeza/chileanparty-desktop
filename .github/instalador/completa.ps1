# Con el juego completo ya publicado: lo saca del instalador antiguo, lo empaca para el nuevo, lo instala con ventana y lo abre
. ./.github/instalador/prueba.ps1
$t = Get-Date; function Va($n) { Dice "$n : $([int]((Get-Date) - $script:t).TotalSeconds) s"; $script:t = Get-Date }
curl.exe -sSL -o antiguo.exe https://github.com/sebacondeza/chileanparty-desktop/releases/download/prueba16/ChileanParty-Instalar.exe
Start-Process ./antiguo.exe -ArgumentList "/VERYSILENT /SUPPRESSMSGBOXES /DIR=$raiz\viejo" -Wait; Remove-Item antiguo.exe; Va 'bajar e instalar el antiguo'
New-Item -ItemType Directory juego1 | Out-Null; Get-ChildItem viejo -File | Where-Object Name -notlike 'unins*' | Move-Item -Destination juego1
Remove-Item -Recurse 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\{7C1B0F0E-5B7C-4C53-9E0E-CA11EA9A27D5}_is1'
./.github/instalador/empaca.ps1 juego1 16 'prueba 16' $web; Va 'empacar'
Dice "pesa $((Get-ChildItem paquete | Measure-Object Length -Sum).Sum)"
'{"numero": 16, "parches": []}' | Set-Content paquete/version.json
$sha = (Get-FileHash juego1/ChileanParty.pck).Hash; Remove-Item -Recurse juego1
$s = Servidor 60 0; $p = Abre '9.log'; $h = Ventana; Start-Sleep 5; [void][V]::SetForegroundWindow($h); Foto $h '9-inicio'; $t = Get-Date
Mouse $h 150 520 $true
for ($i = 0; $i -lt 60 -and -not (Test-Path "$app\unins000.exe"); $i++) { Start-Sleep 5; Foto $h ('9-va-{0:d2}' -f $i) }
for ($i = 0; $i -lt 60 -and (Test-Path "$app\descarga"); $i++) { Start-Sleep 2 }; Va 'bajar e instalar el nuevo'; Start-Sleep 3; Foto $h '9-listo'
if ((Get-FileHash "$app\ChileanParty.pck").Hash -ne $sha) { throw 'Lo instalado no es igual' }; Dice 'lo instalado es idéntico'
Mouse $h 150 520 $true; Start-Sleep 20; Dice "se abrió el juego: $([bool](Get-Process ChileanParty -ErrorAction SilentlyContinue))"
Get-Process ChileanParty -ErrorAction SilentlyContinue | Stop-Process -Force; Stop-Process $s
Dice (Get-ChildItem $app | Out-String)
