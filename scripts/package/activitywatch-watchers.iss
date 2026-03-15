; Inno Setup script for ActivityWatch Watchers (client-only package).
; Run from repo root after package-watchers.sh has built dist/activitywatch-watchers.
; Requires: AW_VERSION env var (e.g. 0.2.0). Optional: set OutputBaseFilename in [Setup].

#define MyAppName "ActivityWatch Watchers"
#define MyAppVersion GetEnv('AW_VERSION')
#define MyAppPublisher "ActivityWatch"
#define MyAppURL "https://activitywatch.net/"
#define RootDir "..\.."
#define DistDir "..\..\dist"
#define WatchersDir "activitywatch-watchers"

[Setup]
AppId={{B8E7F2A1-5600-4E91-9C3D-1A2B3C4D5E6F}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
DefaultDirName={autopf}\{#MyAppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
OutputDir={#DistDir}
OutputBaseFilename=activitywatch-watchers-setup
Compression=lzma
SolidCompression=yes
WizardStyle=modern

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked
Name: "StartMenuEntry"; Description: "Start watchers when Windows starts"; GroupDescription: "Startup"; Flags: unchecked

[Files]
Source: "{#DistDir}\{#WatchersDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\Start ActivityWatch Watchers.bat"; Comment: "Start window and AFK watchers"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\Start ActivityWatch Watchers.bat"; Tasks: desktopicon
Name: "{userstartup}\{#MyAppName}"; Filename: "{app}\Start ActivityWatch Watchers.bat"; Tasks: StartMenuEntry

[Run]
Filename: "{app}\Start ActivityWatch Watchers.bat"; Description: "Start ActivityWatch Watchers now"; Flags: nowait postinstall skipifsilent
