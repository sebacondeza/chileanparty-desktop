# Abre el instalador de prueba en un Windows de verdad, lo maneja con el mouse y saca fotos. Deja todo en visto/.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing, System.Windows.Forms
Add-Type @'
using System; using System.Runtime.InteropServices;
public class V { public struct R { public int l, t, r, b; } public struct P { public int x, y; }
[DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
[DllImport("user32.dll")] public static extern bool GetClientRect(IntPtr h, out R r);
[DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out R r);
[DllImport("user32.dll")] public static extern bool ClientToScreen(IntPtr h, ref P p);
[DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
[DllImport("user32.dll")] public static extern bool SetCursorPos(int x, int y);
[DllImport("user32.dll")] public static extern void mouse_event(int f, int x, int y, int d, int e); }
'@
[void][V]::SetProcessDPIAware()
New-Item -ItemType Directory -Force visto | Out-Null
$raiz = (Get-Location).Path; $web = 'http://127.0.0.1:8123/'
$app = "$env:LOCALAPPDATA\Programs\Chilean Party"
function Dice($t) { $t | Tee-Object -Append visto/resumen.txt }
function Servidor($v, $tope) { Start-Process python -ArgumentList ".github/instalador/servidor.py paquete 8123 $v $tope" -PassThru -WindowStyle Hidden }
function Abre($mas) { Start-Process ./ChileanParty-Instalar.exe -ArgumentList "/origen=${web}juego.ini /version=${web}version.json /LOG=$raiz\visto\$mas" -PassThru }
function Ventana { for ($i = 0; $i -lt 60; $i++) { $p = Get-Process | Where-Object { $_.MainWindowTitle -eq 'Chilean Party' -and $_.ProcessName -like 'ChileanParty-Instalar*' } | Select-Object -First 1; if ($p) { return $p.MainWindowHandle }; Start-Sleep -Milliseconds 500 }; throw 'No apareció la ventana' }
function Foto($h, $n) { $r = New-Object V+R; [void][V]::GetWindowRect($h, [ref]$r); $b = New-Object Drawing.Bitmap ($r.r - $r.l), ($r.b - $r.t); $g = [Drawing.Graphics]::FromImage($b); $g.CopyFromScreen($r.l, $r.t, 0, 0, $b.Size); $b.Save("$raiz\visto\$n.png"); $g.Dispose(); $b.Dispose() }
function Mouse($h, $x, $y, $clic) { $c = New-Object V+R; [void][V]::GetClientRect($h, [ref]$c); $k = $c.r / 960; $p = New-Object V+P; $p.x = [int]($x * $k); $p.y = [int]($y * $k); [void][V]::ClientToScreen($h, [ref]$p); [void][V]::SetCursorPos($p.x, $p.y); Start-Sleep -Milliseconds 300; if ($clic) { [V]::mouse_event(2, 0, 0, 0, 0); Start-Sleep -Milliseconds 60; [V]::mouse_event(4, 0, 0, 0, 0) } }
function Final($p, $n, $s) { if ($p.WaitForExit($s * 1000)) { Dice "$n : salida $($p.ExitCode)" } else { Foto (Ventana) "$n-pegado"; throw "$n no terminó" } }
