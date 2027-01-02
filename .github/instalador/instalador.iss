; Instalador de Chilean Party (Inno Setup 7). Es chico: al abrirlo busca en GitHub la última versión publicada, la baja por partes y la instala.
;   iscc .github\instalador\instalador.iss            el de verdad
;   iscc /DPRUEBA .github\instalador\instalador.iss   acepta /origen= y /version= para probarlo con archivos locales, y /escala=
; Las imágenes están en arte/, al doble del tamaño en que se ven. Cómo es juego.ini: ver empaca.py.
#define ORIGEN "https://github.com/sebacondeza/chileanparty-desktop/releases/latest/download/juego.ini"
#define VERSION "https://raw.githubusercontent.com/sebacondeza/chileanparty-desktop/main/version.json"
#define CUADROS 7
[Setup]
AppId={{7C1B0F0E-5B7C-4C53-9E0E-CA11EA9A27D5}
AppName=Chilean Party
AppVersion=2
AppVerName=Chilean Party
VersionInfoVersion=2.0.0.0
AppPublisher=Chilean Party
OutputDir=..\..
OutputBaseFilename=ChileanParty-Instalar
SetupIconFile=..\icono.ico
UninstallDisplayIcon={app}\ChileanParty.exe
; sin permisos de administrador: queda en la carpeta del usuario, y se puede elegir otra (por ejemplo, en otro disco)
PrivilegesRequired=lowest
DefaultDirName={autopf}\Chilean Party
DisableWelcomePage=yes
DisableDirPage=yes
DisableProgramGroupPage=yes
DisableReadyPage=no
CloseApplications=no
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
WizardStyle=modern dark includetitlebar
ArchiveExtraction=full
Compression=lzma2/max
SolidCompression=yes
[Languages]
Name: "es"; MessagesFile: "compiler:Languages\Spanish.isl"
[Files]
Source: "arte\*"; Flags: dontcopy
Source: "{app}\descarga\juego.7z.001"; DestDir: "{app}"; Flags: external extractarchive ignoreversion recursesubdirs createallsubdirs
[Icons]
Name: "{autoprograms}\Chilean Party"; Filename: "{app}\ChileanParty.exe"
Name: "{autodesktop}\Chilean Party"; Filename: "{app}\ChileanParty.exe"; Check: QuiereAcceso
[Run]
Filename: "{app}\ChileanParty.exe"; Description: "{cm:LaunchProgram,Chilean Party}"; Flags: nowait postinstall skipifsilent
[UninstallDelete]
Type: filesandordirs; Name: "{app}\descarga"
[Code]
type
  TEntrada = record ver, aviso, sin1, sin2: Longword; end;
  TCaja = record x, y, w, h: Single; end;
  TPunto = record x, y: Integer; end;
  TMensaje = record w, m, a, b, t: Longword; x, y: Integer; end;

function GdiplusStartup(var t: Longword; var e: TEntrada; s: Longword): Integer; external 'GdiplusStartup@gdiplus.dll stdcall';
function GdipCreateFromHDC(dc: Longword; var g: Longword): Integer; external 'GdipCreateFromHDC@gdiplus.dll stdcall';
function GdipDeleteGraphics(g: Longword): Integer; external 'GdipDeleteGraphics@gdiplus.dll stdcall';
function GdipSetInterpolationMode(g: Longword; m: Integer): Integer; external 'GdipSetInterpolationMode@gdiplus.dll stdcall';
function GdipSetPixelOffsetMode(g: Longword; m: Integer): Integer; external 'GdipSetPixelOffsetMode@gdiplus.dll stdcall';
function GdipSetTextRenderingHint(g: Longword; m: Integer): Integer; external 'GdipSetTextRenderingHint@gdiplus.dll stdcall';
function GdipLoadImageFromFile(f: String; var i: Longword): Integer; external 'GdipLoadImageFromFile@gdiplus.dll stdcall';
function GdipCreateBitmapFromScan0(w, h, st, f: Integer; d: Longword; var i: Longword): Integer; external 'GdipCreateBitmapFromScan0@gdiplus.dll stdcall';
function GdipGetImageGraphicsContext(i: Longword; var g: Longword): Integer; external 'GdipGetImageGraphicsContext@gdiplus.dll stdcall';
function GdipDisposeImage(i: Longword): Integer; external 'GdipDisposeImage@gdiplus.dll stdcall';
function GdipGetImageWidth(i: Longword; var n: Longword): Integer; external 'GdipGetImageWidth@gdiplus.dll stdcall';
function GdipGetImageHeight(i: Longword; var n: Longword): Integer; external 'GdipGetImageHeight@gdiplus.dll stdcall';
function GdipDrawImageRectRectI(g, i: Longword; x, y, w, h, sx, sy, sw, sh, u: Integer; a, cb, d: Longword): Integer; external 'GdipDrawImageRectRectI@gdiplus.dll stdcall';
function GdipNewPrivateFontCollection(var c: Longword): Integer; external 'GdipNewPrivateFontCollection@gdiplus.dll stdcall';
function GdipPrivateAddFontFile(c: Longword; f: String): Integer; external 'GdipPrivateAddFontFile@gdiplus.dll stdcall';
function GdipCreateFontFamilyFromName(n: String; c: Longword; var f: Longword): Integer; external 'GdipCreateFontFamilyFromName@gdiplus.dll stdcall';
function GdipCreateFont(f: Longword; t: Single; e, u: Integer; var r: Longword): Integer; external 'GdipCreateFont@gdiplus.dll stdcall';
function GdipCreateStringFormat(a, l: Integer; var f: Longword): Integer; external 'GdipCreateStringFormat@gdiplus.dll stdcall';
function GdipSetStringFormatAlign(f: Longword; a: Integer): Integer; external 'GdipSetStringFormatAlign@gdiplus.dll stdcall';
function GdipSetStringFormatTrimming(f: Longword; a: Integer): Integer; external 'GdipSetStringFormatTrimming@gdiplus.dll stdcall';
function GdipCreateSolidFill(c: Longword; var b: Longword): Integer; external 'GdipCreateSolidFill@gdiplus.dll stdcall';
function GdipDeleteBrush(b: Longword): Integer; external 'GdipDeleteBrush@gdiplus.dll stdcall';
function GdipFillRectangleI(g, b: Longword; x, y, w, h: Integer): Integer; external 'GdipFillRectangleI@gdiplus.dll stdcall';
function GdipDrawString(g: Longword; s: String; n: Integer; f: Longword; var c: TCaja; sf, b: Longword): Integer; external 'GdipDrawString@gdiplus.dll stdcall';
function CreateCompatibleDC(dc: Longword): Longword; external 'CreateCompatibleDC@gdi32.dll stdcall';
function CreateCompatibleBitmap(dc: Longword; w, h: Integer): Longword; external 'CreateCompatibleBitmap@gdi32.dll stdcall';
function SelectObject(dc, o: Longword): Longword; external 'SelectObject@gdi32.dll stdcall';
function BitBlt(d: Longword; x, y, w, h: Integer; s: Longword; sx, sy: Integer; r: Longword): Boolean; external 'BitBlt@gdi32.dll stdcall';
function AlphaBlend(d: Longword; x, y, w, h: Integer; s: Longword; sx, sy, sw, sh: Integer; f: Longword): Boolean; external 'AlphaBlend@msimg32.dll stdcall';
function GetDC(w: Longword): Longword; external 'GetDC@user32.dll stdcall';
function ReleaseDC(w, dc: Longword): Integer; external 'ReleaseDC@user32.dll stdcall';
function GetCursorPos(var p: TPunto): Boolean; external 'GetCursorPos@user32.dll stdcall';
function ScreenToClient(w: Longword; var p: TPunto): Boolean; external 'ScreenToClient@user32.dll stdcall';
function GetForegroundWindow: Longword; external 'GetForegroundWindow@user32.dll stdcall';
function SetTimer(w, id, ms, f: Longword): Longword; external 'SetTimer@user32.dll stdcall';
function KillTimer(w, id: Longword): Boolean; external 'KillTimer@user32.dll stdcall';
function PostMessage(w, m, a, b: Longword): Boolean; external 'PostMessageW@user32.dll stdcall';
function PeekMessage(var m: TMensaje; w, a, b, q: Longword): Boolean; external 'PeekMessageW@user32.dll stdcall';
function TranslateMessage(var m: TMensaje): Boolean; external 'TranslateMessage@user32.dll stdcall';
function DispatchMessage(var m: TMensaje): Longword; external 'DispatchMessageW@user32.dll stdcall';
function GetTickCount: Longword; external 'GetTickCount@kernel32.dll stdcall';

const
  INICIO = 0; BAJANDO = 1; INSTALANDO = 2; LISTO = 3; FALLA = 4;
  AMARILLO = $FFD21A; BLANCO = $FFFFFF; GRIS = $C9CAD6;
var
  Interfaz, Ocupado, Conoce, Buscando, Acceso, Cancelado, Salir: Boolean;
  Estado, Sobre, Cuadro, Mezcla, AnchoV, AltoV: Integer;
  Lienzo: TBitmapImage;
  FondoA, FondoB, Reloj: Longword;
  Logo, Boton, BotonH, BotonNo, Barra, BarraF, Franja, MarcaSi, MarcaNo, Letras1, Letras2, FTit, FBot, FTxt, FMin, AlIzq, AlParr, AlCen, AlDer: Longword;
  Escala, Avance, Visto, Rapidez: Extended;
  Hecho, Total, MideN, Cuenta: Int64;
  MideT, CambioT, ReintentoT, TicT: Longword;
  TxtFalla, TxtFalla2, Origen, VersionUrl, JuegoNombre, JuegoUrl, Ini: String;
  JuegoBase, Partes: Integer;
  JuegoBytes, JuegoOcupa: Int64;
  BtnCarpeta, BtnAcceso, BtnSalir: TNewButton;

function QuiereAcceso: Boolean;
begin Result := Acceso; end;

function Px(n: Integer): Integer;
begin Result := Round(n * Escala); end;

function Color(alfa, rgb: Longword): Longword;
begin Result := (alfa shl 24) or rgb; end;

function Peso(n: Int64): String;
begin
  if n >= 1000000000 then Result := Format('%.2f GB', [n / 1000000000.0]) else Result := Format('%d MB', [Integer(n div 1000000)]);
  StringChangeEx(Result, '.', ',', True);
end;

function Entero64(s: String): Int64;
begin Result := StrToInt64Def(Trim(s), 0); end;

{ ---------- dibujo ---------- }
function Imagen(n: String; w, h: Integer): Longword;
var im, g, a, b: Longword; { queda ya achicada al tamaño en que se ve, para que dibujar sea rápido }
begin
  ExtractTemporaryFile(n); GdipLoadImageFromFile(ExpandConstant('{tmp}\') + n, im); GdipGetImageWidth(im, a); GdipGetImageHeight(im, b);
  GdipCreateBitmapFromScan0(Px(w), Px(h), 0, $E200B, 0, Result); GdipGetImageGraphicsContext(Result, g); GdipSetInterpolationMode(g, 7); GdipSetPixelOffsetMode(g, 4);
  GdipDrawImageRectRectI(g, im, 0, 0, Px(w), Px(h), 0, 0, a, b, 2, 0, 0, 0); GdipDeleteGraphics(g); GdipDisposeImage(im);
end;

procedure Pone(g, im: Longword; x, y: Integer);
var a, b: Longword;
begin
  GdipGetImageWidth(im, a); GdipGetImageHeight(im, b);
  GdipDrawImageRectRectI(g, im, Px(x), Px(y), a, b, 0, 0, a, b, 2, 0, 0, 0);
end;

procedure PoneBarra(g: Longword);
var a, b: Longword; n, punta: Integer; { el brochazo termina siempre en pelos de brocha, no en un corte recto }
begin
  GdipGetImageWidth(Barra, a); GdipGetImageHeight(Barra, b); punta := Px(64); n := Round(Integer(a) * Visto);
  if n <= punta then GdipDrawImageRectRectI(g, Barra, Px(34), Px(511), n, b, Integer(a) - n, 0, n, b, 2, 0, 0, 0)
  else begin
    GdipDrawImageRectRectI(g, Barra, Px(34), Px(511), n - punta, b, 0, 0, n - punta, b, 2, 0, 0, 0);
    GdipDrawImageRectRectI(g, Barra, Px(34) + n - punta, Px(511), punta, b, Integer(a) - punta, 0, punta, b, 2, 0, 0, 0);
  end;
end;

procedure Escribe(g, letra, alin: Longword; s: String; x, y, w, h: Integer; rgb: Longword);
var c: TCaja; b: Longword;
begin
  c.x := x * Escala; c.y := y * Escala; c.w := w * Escala; c.h := h * Escala;
  GdipCreateSolidFill(Color(255, rgb), b); GdipDrawString(g, s, Length(s), letra, c, alin, b); GdipDeleteBrush(b);
end;

procedure PreparaCuadro(dc: Longword; n: Integer);
var g, im, a, b: Longword; f: String;
begin
  f := Format('cuadro%d.jpg', [n]);
  if not FileExists(ExpandConstant('{tmp}\') + f) then ExtractTemporaryFile(f);
  if GdipLoadImageFromFile(ExpandConstant('{tmp}\') + f, im) <> 0 then Exit;
  GdipGetImageWidth(im, a); GdipGetImageHeight(im, b);
  GdipCreateFromHDC(dc, g); GdipSetInterpolationMode(g, 7); GdipSetPixelOffsetMode(g, 4);
  GdipDrawImageRectRectI(g, im, 0, 0, AnchoV, Px(540), 0, 0, a, b, 2, 0, 0, 0);
  GdipDeleteGraphics(g); GdipDisposeImage(im);
end;

function TextoBoton: String;
begin
  if Estado = LISTO then Result := '¡A jugar!'
  else if Estado = FALLA then Result := 'Reintentar'
  else if Buscando then Result := 'Un segundo…'
  else if FileExists(AddBackslash(WizardDirValue) + 'ChileanParty.exe') then Result := 'Actualizar'
  else Result := 'Instalar';
end;

function Enlace(n: Integer): Longword;
begin if Sobre = n then Result := BLANCO else Result := AMARILLO; end;

procedure Subraya(g: Longword; x, y, w: Integer);
var b: Longword;
begin GdipCreateSolidFill(Color(255, AMARILLO), b); GdipFillRectangleI(g, b, Px(x), Px(y), Px(w), Px(2)); GdipDeleteBrush(b); end;

function Detalle: String;
var falta: Extended; n: Integer;
begin
  Result := Peso(Hecho) + ' de ' + Peso(Total);
  if Rapidez > 20000 then begin
    Result := Result + Format('  ·  %.1f MB/s', [Rapidez / 1000000]); StringChangeEx(Result, '.', ',', True);
    falta := (Total - Hecho) * 1.0 / Rapidez; n := Round(falta / 60);
    if falta < 50 then Result := Result + '  ·  queda menos de 1 minuto'
    else if n <= 1 then Result := Result + '  ·  queda 1 minuto'
    else if n < 120 then Result := Result + Format('  ·  quedan %d minutos', [n])
    else Result := Result + Format('  ·  quedan %d horas', [Round(falta / 3600)]);
  end;
end;

procedure Dibuja;
var dc, g, v, b: Longword;
begin
  if not Interfaz then Exit;
  dc := Lienzo.Bitmap.Canvas.Handle;
  BitBlt(dc, 0, 0, AnchoV, AltoV, FondoA, 0, 0, $CC0020);
  if Mezcla > 0 then AlphaBlend(dc, 0, 0, AnchoV, Px(540), FondoB, 0, 0, AnchoV, Px(540), Longword(Mezcla) shl 16);
  GdipCreateFromHDC(dc, g); GdipSetInterpolationMode(g, 5); GdipSetPixelOffsetMode(g, 4); GdipSetTextRenderingHint(g, 4);
  GdipCreateSolidFill(Color(255, $0A0D2C), b); GdipFillRectangleI(g, b, 0, Px(538), AnchoV, AltoV - Px(538)); GdipDeleteBrush(b);
  Pone(g, Franja, 0, 430);
  Pone(g, Logo, 16, 8);
  if (Estado = BAJANDO) or (Estado = INSTALANDO) then begin
    if Estado = INSTALANDO then Escribe(g, FTit, AlIzq, 'Instalando', 34, 466, 600, 44, BLANCO)
    else if Cancelado then Escribe(g, FTit, AlIzq, 'Cancelando', 34, 466, 600, 44, BLANCO)
    else if ReintentoT > 0 then Escribe(g, FTit, AlIzq, 'Se cortó internet, reintentando', 34, 466, 600, 44, BLANCO)
    else Escribe(g, FTit, AlIzq, 'Bajando ' + JuegoNombre, 34, 466, 600, 44, BLANCO);
    Escribe(g, FTit, AlDer, Format('%d %%', [Integer(Trunc(Visto * 100 + 0.001))]), 726, 466, 200, 44, AMARILLO);
    Pone(g, BarraF, 34, 511);
    if Visto > 0.004 then PoneBarra(g);
    if Estado = BAJANDO then begin
      Escribe(g, FTxt, AlIzq, Detalle, 34, 552, 640, 26, GRIS);
      Escribe(g, FTxt, AlDer, 'Cancelar', 826, 552, 100, 26, Enlace(4)); if BtnSalir.Focused then Subraya(g, 862, 575, 62);
    end else Escribe(g, FTxt, AlIzq, 'Falta poco: se están dejando los archivos en tu PC.', 34, 552, 640, 26, GRIS);
  end else begin
    if Buscando then Pone(g, BotonNo, 26, 482) else if Sobre = 1 then Pone(g, BotonH, 22, 480) else Pone(g, Boton, 26, 482);
    Escribe(g, FBot, AlCen, TextoBoton, 26, 499, 272, 50, BLANCO);
    if Estado = LISTO then begin
      Escribe(g, FTit, AlIzq, '¡Weno ya! Quedó instalado', 340, 480, 590, 44, AMARILLO);
      Escribe(g, FTxt, AlIzq, 'Cuando salga una versión nueva, el juego te avisa solo.', 340, 524, 480, 26, GRIS);
      Escribe(g, FTxt, AlDer, 'Cerrar', 826, 524, 100, 26, Enlace(4)); if BtnSalir.Focused then Subraya(g, 878, 547, 46);
    end else if Estado = FALLA then begin
      Escribe(g, FTit, AlIzq, TxtFalla, 340, 472, 590, 44, AMARILLO);
      Escribe(g, FTxt, AlParr, TxtFalla2, 340, 512, 586, 50, GRIS);
      Escribe(g, FTxt, AlDer, 'Cambiar carpeta', 766, 560, 160, 26, Enlace(2)); if BtnCarpeta.Focused then Subraya(g, 797, 583, 127);
    end else begin
      Escribe(g, FTxt, AlIzq, 'Queda en  ' + WizardDirValue, 340, 480, 440, 26, BLANCO);
      Escribe(g, FTxt, AlDer, 'Cambiar carpeta', 786, 480, 140, 26, Enlace(2)); if BtnCarpeta.Focused then Subraya(g, 797, 503, 127);
      if Acceso then Pone(g, MarcaSi, 342, 511) else Pone(g, MarcaNo, 342, 511);
      Escribe(g, FTxt, AlIzq, 'Acceso directo en el escritorio', 370, 511, 400, 26, BLANCO); if BtnAcceso.Focused then Subraya(g, 373, 534, 222);
      if Conoce then Escribe(g, FMin, AlIzq, 'Última versión: ' + JuegoNombre + '  ·  baja ' + Peso(JuegoBytes) + '  ·  ocupa ' + Peso(JuegoOcupa), 340, 544, 586, 24, GRIS)
      else if Buscando then Escribe(g, FMin, AlIzq, 'Buscando la última versión…', 340, 544, 586, 24, GRIS);
    end;
  end;
  GdipDeleteGraphics(g);
  v := GetDC(WizardForm.Handle); BitBlt(v, 0, 0, AnchoV, AltoV, dc, 0, 0, $CC0020); ReleaseDC(WizardForm.Handle, v);
end;

{ ---------- qué versión hay y bajarla ---------- }
{ Mientras baja, Inno Setup no atiende la ventana: hay que hacerlo a mano para que se mueva y responda al mouse }
procedure Atiende;
var m: TMensaje; n: Integer;
begin
  if not Interfaz then Exit;
  n := 0; while (n < 50) and PeekMessage(m, 0, 0, 0, 1) do begin TranslateMessage(m); DispatchMessage(m); n := n + 1; end;
end;

function AlBajarChico(const Url, FileName: String; const Progress, ProgressMax: Int64): Boolean;
begin Atiende; Result := not Salir; end;

function Averigua: Boolean;
begin
  Result := Conoce; if Conoce then Exit;
  Buscando := True; Dibuja;
  try
    DownloadTemporaryFile(Origen, 'juego.ini', '', @AlBajarChico);
    Ini := ExpandConstant('{tmp}\juego.ini');
    JuegoNombre := GetIniString('juego', 'nombre', '', Ini); JuegoUrl := GetIniString('juego', 'url', '', Ini);
    JuegoBase := GetIniInt('juego', 'base', 0, 0, 0, Ini); Partes := GetIniInt('juego', 'partes', 0, 0, 0, Ini);
    JuegoBytes := Entero64(GetIniString('juego', 'bytes', '', Ini)); JuegoOcupa := Entero64(GetIniString('juego', 'ocupa', '', Ini));
    Conoce := (Partes > 0) and (JuegoBytes > 0) and (JuegoUrl <> '');
  except
    Log('No se pudo leer la última versión: ' + GetExceptionMessage);
  end;
  Buscando := False; Result := Conoce; Dibuja;
end;

procedure Avisa(a, b: String);
begin Log(a + '. ' + b); Estado := FALLA; TxtFalla := a; TxtFalla2 := b; Dibuja; end;

function AlBajar(const Url, FileName: String; const Progress, ProgressMax: Int64): Boolean;
var t: Longword; r: Extended;
begin
  ReintentoT := 0; t := GetTickCount;
  Avance := (MideN + Progress) * 1.0 / Total; Hecho := MideN + Progress;
  if t - MideT >= 1000 then begin
    { MideT y Cuenta miden la rapidez de a un segundo, suavizada }
    r := (Hecho - Cuenta) * 1000.0 / (t - MideT);
    if Rapidez = 0 then Rapidez := r else Rapidez := Rapidez * 0.75 + r * 0.25;
    if Rapidez < 0 then Rapidez := 0;
    Cuenta := Hecho; MideT := t;
  end;
  Atiende; Result := not Cancelado;
end;

function LibreEn(dir: String): Int64;
var total: Int64;
begin
  while (dir <> '') and not DirExists(dir) and (ExtractFileDir(dir) <> dir) do dir := ExtractFileDir(dir);
  if not GetSpaceOnDisk64(dir, Result, total) then Result := -1;
end;

function EnUso(f: String): Boolean;
var s: TFileStream;
begin
  Result := False; if not FileExists(f) then Exit;
  try s := TFileStream.Create(f, fmOpenReadWrite); s.Free; except Result := True; end;
end;

function Baja: Boolean;
var i, k, intento: Integer; dir, linea, nombre, sha: String; tam, libre, ya: Int64; ok: Boolean; t: Longword;
begin
  Result := False; dir := AddBackslash(WizardDirValue) + 'descarga\';
  if not Averigua then begin Avisa('No hay conexión', 'No se pudo buscar la última versión del juego. Revisa tu internet y vuelve a intentarlo.'); Exit; end;
  if EnUso(AddBackslash(WizardDirValue) + 'ChileanParty.exe') then begin Avisa('El juego está abierto', 'Ciérralo y vuelve a intentarlo.'); Exit; end;
  ya := 0; for i := 1 to Partes do if FileSize64(dir + Format('juego.7z.%.3d', [i]), tam) then ya := ya + tam;
  if FileSize64(AddBackslash(WizardDirValue) + 'ChileanParty.pck', tam) then ya := ya + tam;
  libre := LibreEn(WizardDirValue);
  if (libre >= 0) and (libre + ya < JuegoBytes + JuegoOcupa + 200000000) then begin
    Avisa('Falta espacio en el disco', 'Se necesitan ' + Peso(JuegoBytes + JuegoOcupa + 200000000 - ya) + ' libres y quedan ' + Peso(libre) + '. Libera espacio o elige otra carpeta.'); Exit; end;
  if not ForceDirectories(dir) then begin Avisa('No se puede usar esa carpeta', 'Windows no deja guardar ahí. Elige otra carpeta.'); Exit; end;
  Estado := BAJANDO; Cancelado := False; Hecho := 0; MideN := 0; Cuenta := 0; Avance := 0; Visto := 0; Rapidez := 0; Total := JuegoBytes; MideT := GetTickCount; CambioT := MideT;
  Dibuja;
  for i := 1 to Partes do begin
    linea := GetIniString('partes', IntToStr(i), '', Ini); { nombre|bytes|sha256 }
    k := Pos('|', linea); nombre := Copy(linea, 1, k - 1); Delete(linea, 1, k); k := Pos('|', linea); tam := Entero64(Copy(linea, 1, k - 1)); sha := Copy(linea, k + 1, 64);
    ok := False;
    if FileSize64(dir + nombre, libre) and (libre = tam) then ok := CompareText(GetSHA256OfFile(dir + nombre), sha) = 0;
    if ok then begin MideN := MideN + tam; Hecho := MideN; Avance := Hecho * 1.0 / Total; Cuenta := Hecho; MideT := GetTickCount; Dibuja; end;
    intento := 0;
    while not ok do begin
      try
        if Interfaz then DownloadTemporaryFile(JuegoUrl + nombre, 'parte.bin', sha, @AlBajar) else DownloadTemporaryFile(JuegoUrl + nombre, 'parte.bin', sha, nil);
        DeleteFile(dir + nombre);
        ok := RenameFile(ExpandConstant('{tmp}\parte.bin'), dir + nombre);
        if not ok then begin Avisa('No se pudo guardar', 'Windows no dejó guardar en esa carpeta. Elige otra.'); Exit; end;
        MideN := MideN + tam; Hecho := MideN;
      except
        Log(Format('Parte %d, intento %d: ', [i, intento + 1]) + GetExceptionMessage);
        intento := intento + 1;
        if Cancelado then begin Estado := INICIO; Dibuja; Exit; end;
        if intento >= 5 then begin Avisa('Se cortó la bajada', 'Lo que ya bajó queda guardado: al reintentar sigue desde ahí.'); Exit; end;
        ReintentoT := 1; Rapidez := 0; Hecho := MideN; Cuenta := Hecho;
        t := GetTickCount; while GetTickCount - t < Longword(intento * 1500) do begin Atiende; if Cancelado then Break; Sleep(15); end;
        if Cancelado then begin Estado := INICIO; Dibuja; Exit; end;
        MideT := GetTickCount;
      end;
    end;
  end;
  Avance := 1; Visto := 1; Dibuja; Result := True;
end;

{ Si salió una actualización después del juego completo, la deja puesta tal como la dejaría el juego }
function Dato(s, campo: String; desde: Integer): String;
var k: Integer;
begin
  Result := ''; Delete(s, 1, desde - 1); k := Pos('"' + campo + '"', s); if k = 0 then Exit;
  Delete(s, 1, k + Length(campo) + 1); k := Pos(':', s); Delete(s, 1, k); s := TrimLeft(s);
  if Copy(s, 1, 1) = '"' then begin Delete(s, 1, 1); Result := Copy(s, 1, Pos('"', s) - 1); end
  else while (s <> '') and (s[1] >= '0') and (s[1] <= '9') do begin Result := Result + s[1]; Delete(s, 1, 1); end;
end;

procedure Parche;
var a: AnsiString; s, dir, url: String; k, num: Integer;
begin
  dir := ExpandConstant('{userappdata}\Godot\app_userdata\Chilean Party\');
  try
    DownloadTemporaryFile(VersionUrl, 'version.json', '', nil); LoadStringFromFile(ExpandConstant('{tmp}\version.json'), a); s := String(a);
    num := StrToIntDef(Dato(s, 'numero', 1), 0); if num <= JuegoBase then Exit;
    k := Pos('"parches"', s); if k = 0 then Exit; Delete(s, 1, k);
    while (Pos('"base"', s) > 0) and (Dato(s, 'base', 1) <> IntToStr(JuegoBase)) do Delete(s, 1, Pos('"base"', s) + 5);
    if Pos('"base"', s) = 0 then Exit;
    Delete(s, 1, Pos('"base"', s) - 1); url := Dato(s, 'url', 1); Log('Actualización ' + IntToStr(num) + ': ' + url);
    if Interfaz then begin
      JuegoNombre := 'la actualización'; Total := Entero64(Dato(s, 'bytes', 1)); if Total < 1 then Total := 1;
      Hecho := 0; MideN := 0; Cuenta := 0; Rapidez := 0; Avance := 0; Visto := 0; Cancelado := False; MideT := GetTickCount; Estado := BAJANDO; Dibuja;
      DownloadTemporaryFile(url, 'parche.pck', Dato(s, 'sha256', 1), @AlBajar);
    end else DownloadTemporaryFile(url, 'parche.pck', Dato(s, 'sha256', 1), nil);
    ForceDirectories(dir); DeleteFile(dir + 'parche.pck');
    if RenameFile(ExpandConstant('{tmp}\parche.pck'), dir + 'parche.pck') then SaveStringToFile(dir + 'parche.json', Format('{"base": %d, "numero": %d}', [JuegoBase, num]), False);
  except
    Log('Sin actualización (la ofrece el juego al abrirse): ' + GetExceptionMessage);
  end;
  Estado := INSTALANDO; Salir := False;
end;

{ ---------- botones ---------- }
procedure EligeCarpeta(Sender: TObject);
var d: String;
begin
  if Buscando or ((Estado <> INICIO) and (Estado <> FALLA)) then Exit;
  d := WizardDirValue; while (d <> '') and not DirExists(d) and (ExtractFileDir(d) <> d) do d := ExtractFileDir(d);
  if BrowseForFolder('¿Dónde quieres instalar Chilean Party?', d, True) then begin
    if CompareText(ExtractFileName(RemoveBackslashUnlessRoot(d)), 'Chilean Party') <> 0 then d := AddBackslash(d) + 'Chilean Party';
    WizardForm.DirEdit.Text := d; Estado := INICIO;
  end;
  Dibuja;
end;

procedure CambiaAcceso(Sender: TObject);
begin if Estado = INICIO then begin Acceso := not Acceso; Dibuja; end; end;

procedure Sale(Sender: TObject);
begin
  if Estado = BAJANDO then begin Cancelado := True; Dibuja; end
  else if Estado = LISTO then begin if WizardForm.RunList.Items.Count > 0 then WizardForm.RunList.Checked[0] := False; WizardForm.NextButton.OnClick(WizardForm.NextButton); end;
end;

procedure Principal;
begin if not Buscando and ((Estado = INICIO) or (Estado = FALLA) or (Estado = LISTO)) then WizardForm.NextButton.OnClick(WizardForm.NextButton); end;

function Dentro(p: TPunto; x, y, w, h: Integer): Boolean;
begin Result := (p.x >= Px(x)) and (p.x < Px(x + w)) and (p.y >= Px(y)) and (p.y < Px(y + h)); end;

function QueHay: Integer;
var p: TPunto;
begin
  Result := 0; if (GetForegroundWindow <> WizardForm.Handle) or not GetCursorPos(p) then Exit;
  ScreenToClient(WizardForm.Handle, p);
  case Estado of
    BAJANDO: if Dentro(p, 846, 542, 90, 40) then Result := 4;
    LISTO: if Dentro(p, 26, 482, 290, 78) then Result := 1 else if Dentro(p, 860, 516, 76, 40) then Result := 4;
    FALLA: if Dentro(p, 26, 482, 290, 78) then Result := 1 else if Dentro(p, 800, 550, 136, 40) then Result := 2;
    INICIO: if Buscando then Result := 0 else if Dentro(p, 26, 482, 290, 78) then Result := 1 else if Dentro(p, 796, 472, 140, 36) then Result := 2 else if Dentro(p, 336, 508, 270, 32) then Result := 3;
  end;
end;

procedure Toca(Sender: TObject);
begin
  case QueHay of
    1: Principal;
    2: EligeCarpeta(nil);
    3: CambiaAcceso(nil);
    4: Sale(nil);
  end;
end;

procedure Tic(w, m, id, t: Longword);
var n: Integer; cambio: Boolean;
begin
  if Ocupado or not Interfaz then Exit;
  Ocupado := True; TicT := GetTickCount;
  try
    n := QueHay; cambio := n <> Sobre; Sobre := n;
    if n > 0 then Lienzo.Cursor := crHand else Lienzo.Cursor := crDefault;
    if (Estado = BAJANDO) or (Estado = INSTALANDO) then begin
      if Visto < Avance then Visto := Visto + (Avance - Visto) * 0.2;
      if Mezcla > 0 then begin
        Mezcla := Mezcla + 9;
        if Mezcla >= 255 then begin BitBlt(FondoA, 0, 0, AnchoV, AltoV, FondoB, 0, 0, $CC0020); Mezcla := 0; CambioT := GetTickCount; end;
      end else if GetTickCount - CambioT > 7000 then begin Cuadro := (Cuadro + 1) mod {#CUADROS}; PreparaCuadro(FondoB, Cuadro); Mezcla := 1; end;
      cambio := True;
    end else if Mezcla > 0 then begin Mezcla := Mezcla + 9; if Mezcla >= 255 then begin BitBlt(FondoA, 0, 0, AnchoV, AltoV, FondoB, 0, 0, $CC0020); Mezcla := 0; end; cambio := True; end;
    if cambio or BtnCarpeta.Focused or BtnAcceso.Focused or BtnSalir.Focused then Dibuja;
  finally
    Ocupado := False;
  end;
  if (Estado = INICIO) and not Conoce and not Buscando and (ReintentoT = 0) then begin ReintentoT := 1; Averigua; ReintentoT := 0; if not Conoce then Avisa('No hay conexión', 'No se pudo buscar la última versión del juego. Revisa tu internet y vuelve a intentarlo.'); end;
end;

function BotonOculto(s: String; f: TNotifyEvent): TNewButton;
begin { fuera de la vista: para usar el instalador con el teclado y con lectores de pantalla }
  Result := TNewButton.Create(WizardForm); Result.Parent := WizardForm; Result.Caption := s; Result.OnClick := f; Result.SetBounds(-3000, 0, 100, 30);
end;

function NuevoFondo: Longword;
var dc: Longword;
begin dc := GetDC(0); Result := CreateCompatibleDC(dc); SelectObject(Result, CreateCompatibleBitmap(dc, AnchoV, AltoV)); ReleaseDC(0, dc); end;

procedure InitializeWizard;
var e: TEntrada; t, fa, fb, i: Longword; k: Integer;
begin
  Acceso := True; Origen := '{#ORIGEN}'; VersionUrl := '{#VERSION}'; Escala := ScaleX(1000) / 1000.0;
#ifdef PRUEBA
  Origen := ExpandConstant('{param:origen|{#ORIGEN}}'); VersionUrl := ExpandConstant('{param:version|{#VERSION}}');
  Escala := Escala * StrToIntDef(ExpandConstant('{param:escala|100}'), 100) / 100.0;
#endif
  if WizardSilent then Exit;
  AnchoV := Px(960); AltoV := Px(600);
  e.ver := 1; if GdiplusStartup(t, e, 0) <> 0 then Exit;
  Logo := Imagen('logo.png', 384, 90); Boton := Imagen('boton.png', 290, 78); BotonH := Imagen('boton_h.png', 298, 82); BotonNo := Imagen('boton_no.png', 290, 78); Barra := Imagen('barra.png', 892, 32); BarraF := Imagen('barra_f.png', 892, 32);
  Franja := Imagen('franja.png', 960, 180); MarcaSi := Imagen('marca_si.png', 22, 22); MarcaNo := Imagen('marca_no.png', 22, 22);
  ExtractTemporaryFile('bangers.ttf'); ExtractTemporaryFile('nunito.ttf');
  GdipNewPrivateFontCollection(Letras1); GdipPrivateAddFontFile(Letras1, ExpandConstant('{tmp}\bangers.ttf')); GdipCreateFontFamilyFromName('Bangers', Letras1, fa);
  GdipNewPrivateFontCollection(Letras2); GdipPrivateAddFontFile(Letras2, ExpandConstant('{tmp}\nunito.ttf')); GdipCreateFontFamilyFromName('Nunito CP', Letras2, fb);
  GdipCreateFont(fa, 31 * Escala, 0, 2, FTit); GdipCreateFont(fa, 38 * Escala, 0, 2, FBot); GdipCreateFont(fb, 16 * Escala, 0, 2, FTxt); GdipCreateFont(fb, 14 * Escala, 0, 2, FMin);
  GdipCreateStringFormat($1000, 0, AlIzq); GdipSetStringFormatTrimming(AlIzq, 5); GdipCreateStringFormat(0, 0, AlParr); GdipCreateStringFormat($1000, 0, AlCen); GdipSetStringFormatAlign(AlCen, 1); GdipCreateStringFormat($1000, 0, AlDer); GdipSetStringFormatAlign(AlDer, 2);
  WizardForm.ClientWidth := AnchoV; WizardForm.ClientHeight := AltoV; WizardForm.Caption := 'Chilean Party';
  WizardForm.OuterNotebook.Anchors := []; WizardForm.OuterNotebook.Align := alNone; WizardForm.OuterNotebook.Left := -6000;
  WizardForm.Bevel.Anchors := []; WizardForm.Bevel.Left := -6000;
  WizardForm.NextButton.Anchors := []; WizardForm.NextButton.Left := -6000; WizardForm.BackButton.Anchors := []; WizardForm.BackButton.Left := -6000; WizardForm.CancelButton.Anchors := []; WizardForm.CancelButton.Left := -6000;
  FondoA := NuevoFondo; FondoB := NuevoFondo; PreparaCuadro(FondoA, 0);
  Lienzo := TBitmapImage.Create(WizardForm); Lienzo.Parent := WizardForm; Lienzo.SetBounds(0, 0, AnchoV, AltoV); Lienzo.Bitmap.Width := AnchoV; Lienzo.Bitmap.Height := AltoV; Lienzo.OnClick := @Toca; Lienzo.OnDblClick := @Toca;
  BtnCarpeta := BotonOculto('Cambiar carpeta', @EligeCarpeta); BtnAcceso := BotonOculto('Acceso directo en el escritorio', @CambiaAcceso); BtnSalir := BotonOculto('Cancelar o cerrar', @Sale);
  Interfaz := True; Buscando := False; CambioT := GetTickCount;
  Dibuja; i := GetTickCount; for k := 1 to 20 do Dibuja; Log(Format('Dibujar 20 veces: %d ms', [Integer(GetTickCount - i)]));
  Reloj := SetTimer(0, 0, 33, CreateCallback(@Tic));
end;

function ShouldSkipPage(PageID: Integer): Boolean;
begin Result := (PageID <> wpReady) and (PageID <> wpFinished); end;

function NextButtonClick(CurPageID: Integer): Boolean;
begin
  Result := True; if CurPageID <> wpReady then Exit;
  Result := Baja;
  if Salir then PostMessage(WizardForm.Handle, $10, 0, 0);
end;

procedure CancelButtonClick(CurPageID: Integer; var Cancel, Confirm: Boolean);
begin
  Confirm := False;
  if Estado = BAJANDO then begin Cancelado := True; Salir := True; Cancel := False; end
  else if Buscando then begin Salir := True; Cancel := False; end
  else if Estado = INSTALANDO then Cancel := False;
end;

procedure CurStepChanged(CurStep: TSetupStep);
begin
  if CurStep = ssInstall then begin Estado := INSTALANDO; Avance := 0; Visto := 0; Dibuja; end
  else if CurStep = ssPostInstall then begin
    DelTree(ExpandConstant('{app}\descarga'), True, True, True);
    RegWriteStringValue(HKCU, 'Software\Microsoft\Windows\CurrentVersion\Uninstall\{7C1B0F0E-5B7C-4C53-9E0E-CA11EA9A27D5}_is1', 'DisplayVersion', JuegoNombre);
    RegWriteDWordValue(HKCU, 'Software\Microsoft\Windows\CurrentVersion\Uninstall\{7C1B0F0E-5B7C-4C53-9E0E-CA11EA9A27D5}_is1', 'EstimatedSize', JuegoOcupa div 1024);
    Parche;
  end;
end;

procedure CurInstallProgressChanged(CurProgress, MaxProgress: Integer);
begin if MaxProgress > 0 then Avance := CurProgress / (MaxProgress * 1.0); if Interfaz and (GetTickCount - TicT > 40) then Tic(0, 0, 0, 0); end;

procedure CurPageChanged(CurPageID: Integer);
begin
  if not Interfaz then Exit;
  if CurPageID = wpFinished then begin Estado := LISTO; Cuadro := 1; PreparaCuadro(FondoB, 1); Mezcla := 1; end;
  Dibuja;
end;

procedure DeinitializeSetup;
begin if Reloj <> 0 then KillTimer(0, Reloj); Interfaz := False; end;
