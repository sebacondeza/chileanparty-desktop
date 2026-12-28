; Instalador de Chilean Party (Inno Setup). Lo compila el workflow:  iscc /DNOMBRE="prueba 9" /DNUMERO=9 .github\instalador.iss
#ifndef NOMBRE
  #define NOMBRE "prueba"
  #define NUMERO "0"
#endif
[Setup]
AppId={{7C1B0F0E-5B7C-4C53-9E0E-CA11EA9A27D5}
AppName=Chilean Party
AppVersion={#NOMBRE}
AppVerName=Chilean Party {#NOMBRE}
VersionInfoVersion=1.0.0.{#NUMERO}
AppPublisher=Chilean Party
SourceDir=..
OutputDir=.
OutputBaseFilename=ChileanParty-Instalar
SetupIconFile=.github\icono.ico
UninstallDisplayIcon={app}\ChileanParty.exe
; sin permisos de administrador: queda en la carpeta del usuario, y se puede elegir otra (por ejemplo, en otro disco)
PrivilegesRequired=lowest
DefaultDirName={autopf}\Chilean Party
DisableDirPage=no
DisableProgramGroupPage=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
WizardStyle=modern
Compression=lzma2/normal
LZMADictionarySize=65536
LZMAUseSeparateProcess=yes
LZMANumBlockThreads=4
SolidCompression=yes
[Languages]
Name: "es"; MessagesFile: "compiler:Languages\Spanish.isl"
[Tasks]
Name: "escritorio"; Description: "{cm:CreateDesktopIcon}"
[Files]
Source: "juego\ChileanParty\*"; DestDir: "{app}"; Flags: ignoreversion
[Icons]
Name: "{autoprograms}\Chilean Party"; Filename: "{app}\ChileanParty.exe"
Name: "{autodesktop}\Chilean Party"; Filename: "{app}\ChileanParty.exe"; Tasks: escritorio
[Run]
Filename: "{app}\ChileanParty.exe"; Description: "{cm:LaunchProgram,Chilean Party}"; Flags: nowait postinstall skipifsilent
