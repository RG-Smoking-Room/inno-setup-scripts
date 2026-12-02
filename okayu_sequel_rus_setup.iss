[Setup]
WizardStyle=modern dynamic
DisableWelcomePage=False
AppName=Okayu Nyumu! R Russian Patch
AppVersion=1.0
AppCopyright=RG Smoking Room
PrivilegesRequired=lowest
ShowLanguageDialog=no
Encryption=True
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
Password=ACatGirlIsFineToo
DefaultDirName={reg:HKLM\Software\Microsoft\Windows\CurrentVersion\Uninstall\Steam App 4580450,InstallLocation|C:\Program Files (x86)\Steam\steamapps\common\おかゆにゅ～～む！R}
AppPublisher=RG Smoking Room
AppPublisherURL=https://vk.ru/onthecrack
UninstallDisplayName=Okayu Nyumu! R Russian Patch
EnableDirDoesntExistWarning=True
DirExistsWarning=no
WizardSmallImageFile=D:\Downloads\rpatool\release-user\okayu_sequel\Steam\okayu_sequel_installer_small_image.png
WizardSmallImageFileDynamicDark=D:\Downloads\rpatool\release-user\okayu_sequel\Steam\okayu_sequel_installer_small_image.png
WizardImageFile=D:\Downloads\rpatool\release-user\okayu_sequel\Steam\okayu_sequel_installer_image.png
WizardImageFileDynamicDark=D:\Downloads\rpatool\release-user\okayu_sequel\Steam\okayu_sequel_installer_image.png
Compression=lzma2/ultra64
InternalCompressLevel=ultra64
AppendDefaultDirName=False
InfoBeforeFile=D:\Downloads\rpatool\release-user\okayu_sequel\Steam\okayu_sequel_before.rtf
SetupIconFile=D:\Downloads\rpatool\release-user\okayu_sequel\Steam\okayu_sequel_installer_icon.ico
UninstallDisplayIcon=D:\Downloads\rpatool\release-user\okayu_sequel\Steam\okayu_sequel_uninstaller_icon.ico
VersionInfoVersion=1.0
VersionInfoDescription=Okayu Nyumu! R Russian Patch

[Languages]
Name: "russian"; MessagesFile: "compiler:Languages\Russian.isl"

[Files]
Source: "release-user\okayu_sequel\Steam\Patch\*"; DestDir: "{app}"; Flags: ignoreversion
; Source: "release-user\okayu_sequel\Steam\Patch\Voiceover\*"; DestDir: "{app}"; Flags: ignoreversion; Tasks: replacevoiceover

[Tasks]
Name: "replacevoiceover"; Description: "Установить русскую озвучку"; GroupDescription: "Другие задачи:"; Flags: unchecked

[Code] 
procedure CurStepChanged(CurStep: TSetupStep);
begin
  if CurStep = ssInstall then begin
    if WizardIsTaskSelected('replacevoiceover') then begin
      MsgBox('Всё ещё ждёте? Ладно, я вместе с вами подожду. ;)', mbInformation, MB_OK);
    end;
  end;
end;