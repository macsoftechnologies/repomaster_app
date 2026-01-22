[Setup]
AppName=Repo Master
AppVersion=1.0.0
DefaultDirName={pf}\RepoMaster
DefaultGroupName=RepoMaster
OutputBaseFilename=RepoMaster_Setup
Compression=lzma
SolidCompression=yes

; ✅ Installer icon
SetupIconFile=build\windows\x64\runner\Release\app_icon.ico

; Optional but recommended
ArchitecturesInstallIn64BitMode=x64
DisableProgramGroupPage=yes

[Files]
; ✅ Copy entire Flutter release folder
Source: "build\windows\x64\runner\Release\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion

[Icons]
; ✅ Force shortcuts to use EXE icon
Name: "{group}\RepoMaster"; Filename: "{app}\repo_master.exe"; IconFilename: "{app}\repo_master.exe"
Name: "{commondesktop}\RepoMaster"; Filename: "{app}\repo_master.exe"; IconFilename: "{app}\repo_master.exe"

[Run]
Filename: "{app}\repo_master.exe"; Description: "Launch RepoMaster"; Flags: nowait postinstall skipifsilent
