; DRS ERP — Windows installer (Inno Setup 6.5+, free).
; Compiled by .github/workflows/release-windows.yml:
;   ISCC /DAppVersion=<x.y.z> /DSourceDir=<flutter Release folder> /DOutputDir=<out> /DOutputBase=<name> drs-erp.iss
; Per-user install by default (no administrator rights needed); the user may choose
; "install for all users" in the dialog, which then asks for elevation.

#ifndef AppVersion
  #define AppVersion "0.0.0"
#endif
#ifndef SourceDir
  #error SourceDir (the flutter build\windows\x64\runner\Release folder) is required
#endif
#ifndef OutputDir
  #define OutputDir "out"
#endif
#ifndef OutputBase
  #define OutputBase "DRS-ERP-Setup-" + AppVersion
#endif

#define AppName "DRS ERP"
#define AppPublisher "CTO DRS"
#define AppExeName "drs_erp_client.exe"

[Setup]
; a fixed AppId keeps upgrades and the uninstaller entry stable across versions — never change it
AppId={{6B7E2C3A-4D1F-4E8B-9A55-0D2F7C1E9B41}
AppName={#AppName}
AppVersion={#AppVersion}
AppVerName={#AppName} {#AppVersion}
AppPublisher={#AppPublisher}
AppCopyright=Copyright (C) 2026 {#AppPublisher}. All rights reserved.
VersionInfoVersion={#AppVersion}
VersionInfoProductName={#AppName}
VersionInfoCompany={#AppPublisher}
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
SetupIconFile=assets\app_icon.ico
UninstallDisplayIcon={app}\{#AppExeName}
UninstallDisplayName={#AppName}
OutputDir={#OutputDir}
OutputBaseFilename={#OutputBase}
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
ShowLanguageDialog=yes
LicenseFile=license.txt
CloseApplications=yes
RestartApplications=no

[Languages]
Name: "arabic"; MessagesFile: "languages\Arabic.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[CustomMessages]
arabic.LaunchApp=تشغيل {#AppName}
english.LaunchApp=Launch {#AppName}

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
; the whole flutter Release folder (exe, flutter_windows.dll, plugin DLLs, data\) — no debug
; symbols: the workflow builds with --split-debug-info outside this folder and removes *.pdb
Source: "{#SourceDir}\*"; DestDir: "{app}"; Excludes: "*.pdb,*.ilk,*.lib,*.exp"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\{#AppName}"; Filename: "{app}\{#AppExeName}"
Name: "{group}\{cm:UninstallProgram,{#AppName}}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\{#AppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#AppExeName}"; Description: "{cm:LaunchApp}"; Flags: nowait postinstall skipifsilent
