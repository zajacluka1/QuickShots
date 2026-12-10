#ifndef ReleaseDir
  #define ReleaseDir "..\dist"
#endif
#define AppVersion GetVersionNumbersString(ReleaseDir + "\QuickShots.exe")

[Setup]
AppId={{4B51C39A-7D8E-4C12-967A-68D46E91F53B}
AppName=QuickShots
AppVersion={#AppVersion}
AppVerName=QuickShots {#AppVersion}
DefaultDirName={localappdata}\Programs\QuickShots
DefaultGroupName=QuickShots
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0.19041
UninstallDisplayIcon={app}\QuickShots.exe
SetupIconFile=..\assets\quickshots.ico
WizardStyle=modern
WizardImageFile=wizard-large.bmp,wizard-large-2x.bmp
WizardSmallImageFile=wizard-small.bmp,wizard-small-2x.bmp
DisableWelcomePage=no
Compression=lzma2
SolidCompression=yes
OutputDir={#ReleaseDir}
OutputBaseFilename=QuickShots-Setup
; Makes Setup tell Windows to refresh its icon cache, so an updated icon shows on the taskbar and Start menu straight away.
ChangesAssociations=yes
CloseApplications=no
RestartApplications=no
UninstallDisplayName=QuickShots
VersionInfoVersion={#AppVersion}

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Shortcuts:"; Flags: unchecked

[Files]
Source: "{#ReleaseDir}\QuickShots.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\QUICKSTART.md"; DestDir: "{app}"; DestName: "README.md"; Flags: ignoreversion
Source: "{#ReleaseDir}\LICENSE"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#ReleaseDir}\THIRD-PARTY-NOTICES.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#ReleaseDir}\licenses\*.txt"; DestDir: "{app}\licenses"; Flags: ignoreversion

[Icons]
Name: "{group}\QuickShots"; Filename: "{app}\QuickShots.exe"; WorkingDir: "{app}"
Name: "{userdesktop}\QuickShots"; Filename: "{app}\QuickShots.exe"; WorkingDir: "{app}"; Tasks: desktopicon

[Run]
Filename: "{app}\QuickShots.exe"; Description: "Open QuickShots"; Flags: nowait postinstall skipifsilent unchecked

[Code]
procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
var
  Command: String;
begin
  if CurUninstallStep = usUninstall then
    if RegQueryStringValue(HKCU, 'Software\Microsoft\Windows\CurrentVersion\Run', 'QuickShots', Command) then
      if CompareText(Command, '"' + ExpandConstant('{app}\QuickShots.exe') + '" --tray') = 0 then
        RegDeleteValue(HKCU, 'Software\Microsoft\Windows\CurrentVersion\Run', 'QuickShots');
end;

procedure InitializeWizard();
begin
  WizardForm.WelcomeLabel2.Caption := 'Capture, annotate, and share screenshots with QuickShots.' + #13#10 + #13#10 +
    'Before updating, choose Quit QuickShots from the system tray so your current screenshot is saved.';
end;
