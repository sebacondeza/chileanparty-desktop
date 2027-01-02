# Prueba rápida con un juego de mentira de 130 MB
. ./.github/instalador/prueba.ps1
New-Item -ItemType Directory -Force falso, paquete | Out-Null
Copy-Item "$env:windir\System32\where.exe" falso/ChileanParty.exe
$b = New-Object byte[] 130000000; (New-Object Random 1).NextBytes($b); [IO.File]::WriteAllBytes("$raiz\falso\ChileanParty.pck", $b)
Push-Location falso; 7z a -mx=1 -v20m ../paquete/juego.7z * | Out-Null; Pop-Location
python .github/instalador/empaca.py paquete 16 'prueba 16' 130050000 $web
[IO.File]::WriteAllBytes("$raiz\paquete\p.pck", $b[0..39999999])
"{`"numero`": 17, `"novedades`": `"x`", `"parche`": {`"base`": 14, `"url`": `"no`"}, `"parches`": [{`"base`": 15, `"url`": `"no`", `"sha256`": `"no`"}, {`"base`": 16, `"url`": `"${web}p.pck`", `"sha256`": `"$((Get-FileHash paquete/p.pck).Hash)`", `"bytes`": 40000000}]}" | Set-Content paquete/version.json
Get-Content paquete/juego.ini
# 1. sin conexión
$p = Abre '1.log'; $h = Ventana; Start-Sleep 8; [void][V]::SetForegroundWindow($h); Foto $h '1-sin-conexion'
# 2. vuelve la conexión, se cae a la mitad y después sigue
$s = Servidor 14 60000000; Start-Sleep 2; Mouse $h 150 520 $true; Start-Sleep 7; Foto $h '2-se-corta'; Start-Sleep 22; Foto $h '2-fallo'
$antes = (Get-ChildItem "$app\descarga").Count; Dice "partes guardadas al cortarse: $antes"
$s = Servidor 14 '0 15000000'; Start-Sleep 2; Mouse $h 150 520 $true; Start-Sleep 5; Foto $h '3-sigue'; Dice "responde con la conexión callada: $((Get-Process -Name ChileanParty-Instalar* | ForEach-Object Responding) -join ' ')"; Start-Sleep 1; Mouse $h 890 560 $false; Foto $h '3-cancelar'; Mouse $h 890 560 $true; Start-Sleep 7; Foto $h '4-inicio'
Mouse $h 150 520 $false; Foto $h '4-inicio-encima'; Mouse $h 400 522 $true; Start-Sleep 1; Foto $h '4-sin-acceso'; Mouse $h 400 522 $true
Mouse $h 860 490 $true; Start-Sleep 3; $b2 = [Windows.Forms.Screen]::PrimaryScreen.Bounds; $bm = New-Object Drawing.Bitmap $b2.Width, $b2.Height; [Drawing.Graphics]::FromImage($bm).CopyFromScreen(0, 0, 0, 0, $bm.Size); $bm.Save("$raiz\visto\4-carpeta.png"); [Windows.Forms.SendKeys]::SendWait('{ESC}'); Start-Sleep 1
Mouse $h 150 520 $true
for ($i = 0; $i -lt 26; $i++) { Start-Sleep -Milliseconds 700; Foto $h ('5-baja-{0:d2}' -f $i) }
for ($i = 0; $i -lt 60 -and ((Test-Path "$app\descarga") -or -not (Test-Path "$app\unins000.exe")); $i++) { Start-Sleep 1 }; for ($i = 0; $i -lt 30 -and -not (Test-Path "$env:APPDATA\Godot\app_userdata\Chilean Party\parche.json"); $i++) { Start-Sleep 1 }; Start-Sleep 4; Foto $h '6-listo'; Mouse $h 905 535 $true; Final $p 'con ventana' 20
Dice (Get-ChildItem $app | Out-String)
Dice "acceso : $(Test-Path "$([Environment]::GetFolderPath('Desktop'))\Chilean Party.lnk")"
$d = "$env:APPDATA\Godot\app_userdata\Chilean Party"; Dice "parche : $((Get-Item $d/parche.pck).Length) $(Get-Content $d/parche.json)"
if ((Get-FileHash "$app\ChileanParty.pck").Hash -ne (Get-FileHash falso/ChileanParty.pck).Hash) { throw 'Lo instalado no es igual' }
# 3. desinstalar y en silencio
$u = Start-Process "$app\unins000.exe" -ArgumentList '/VERYSILENT' -PassThru -Wait; Start-Sleep 3; Dice "desinstalado : $($u.ExitCode), queda: $(Get-ChildItem $app -Recurse -ErrorAction SilentlyContinue | ForEach-Object Name)"
Stop-Process $s; $s = Servidor 200 0; Start-Sleep 1
# con base 15 y el version.json de verdad: tiene que bajar de GitHub la actualización real
(Get-Content paquete/juego.ini) -replace '^base=16', 'base=15' | Set-Content paquete/juego.ini
$p = Start-Process ./ChileanParty-Instalar.exe -ArgumentList "/origen=${web}juego.ini /LOG=$raiz\visto\7.log /VERYSILENT /SUPPRESSMSGBOXES" -PassThru; Final $p 'en silencio' 120; Dice "actualización de GitHub: $((Get-Item $d/parche.pck).Length) $(Get-Content $d/parche.json)"; Dice "en silencio quedó: $(Test-Path $app\ChileanParty.pck)"
# 4. pantalla al 150 %, actualizando
Set-DisplayResolution -Width 1920 -Height 1080 -Force -ErrorAction SilentlyContinue
$p = Abre '8.log /escala=150'; $h = Ventana; Start-Sleep 4; Foto $h '8-grande'; [V]::SetForegroundWindow($h); [Windows.Forms.SendKeys]::SendWait('{TAB}{TAB}'); Start-Sleep 1; Foto $h '8-teclado'; Stop-Process $p -Force
Get-Process ChileanParty-Instalar* | Stop-Process -Force; Stop-Process $s
