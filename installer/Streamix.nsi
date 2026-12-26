Unicode true
!include "MUI2.nsh"

!define APPNAME "Streamix"
!define VERSION "1.1.4"
!define PUBLISHER "Streamix"
!define APPEXE "Streamix.exe"
!define SOURCE "D:\Streamix\streamix_flutter\build\windows\x64\runner\Release"
!define ICON "D:\Streamix\streamix_flutter\windows\runner\resources\app_icon.ico"
!define UNINSTKEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\Streamix"

Name "${APPNAME} ${VERSION}"
OutFile "D:\Streamix\StreamixSetup.exe"
InstallDir "$LOCALAPPDATA\Streamix"
InstallDirRegKey HKCU "Software\Streamix" "InstallDir"
RequestExecutionLevel user
SetCompressor /SOLID lzma
SetCompressorDictSize 64

!define MUI_ABORTWARNING
!define MUI_ICON "${ICON}"
!define MUI_UNICON "${ICON}"
!define MUI_FINISHPAGE_RUN "$INSTDIR\${APPEXE}"
!define MUI_FINISHPAGE_RUN_TEXT "Launch Streamix"

!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH

!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES

!insertmacro MUI_LANGUAGE "English"

VIProductVersion "1.1.3.0"
VIAddVersionKey "ProductName" "${APPNAME}"
VIAddVersionKey "FileDescription" "${APPNAME} installer"
VIAddVersionKey "FileVersion" "${VERSION}"
VIAddVersionKey "ProductVersion" "${VERSION}"
VIAddVersionKey "CompanyName" "${PUBLISHER}"
VIAddVersionKey "LegalCopyright" "${PUBLISHER}"

Section "Streamix" SecMain
  SectionIn RO
  ; Stop a running copy first so its DLLs, exe and bundled extension runtime
  ; (exthost\runtime\bin\java.exe) are not locked while files are replaced.
  nsExec::ExecToLog 'taskkill /F /IM ${APPEXE} /T'
  Pop $0
  Sleep 600
  RMDir /r "$INSTDIR\exthost"
  SetOutPath "$INSTDIR"
  File /r "${SOURCE}\*.*"
  WriteUninstaller "$INSTDIR\Uninstall.exe"

  CreateShortcut "$DESKTOP\Streamix.lnk" "$INSTDIR\${APPEXE}"
  CreateDirectory "$SMPROGRAMS\Streamix"
  CreateShortcut "$SMPROGRAMS\Streamix\Streamix.lnk" "$INSTDIR\${APPEXE}"
  CreateShortcut "$SMPROGRAMS\Streamix\Uninstall Streamix.lnk" "$INSTDIR\Uninstall.exe"

  WriteRegStr HKCU "Software\Streamix" "InstallDir" "$INSTDIR"
  WriteRegStr HKCU "${UNINSTKEY}" "DisplayName" "${APPNAME}"
  WriteRegStr HKCU "${UNINSTKEY}" "DisplayVersion" "${VERSION}"
  WriteRegStr HKCU "${UNINSTKEY}" "Publisher" "${PUBLISHER}"
  WriteRegStr HKCU "${UNINSTKEY}" "DisplayIcon" "$INSTDIR\${APPEXE}"
  WriteRegStr HKCU "${UNINSTKEY}" "InstallLocation" "$INSTDIR"
  WriteRegStr HKCU "${UNINSTKEY}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
  WriteRegDWORD HKCU "${UNINSTKEY}" "NoModify" 1
  WriteRegDWORD HKCU "${UNINSTKEY}" "NoRepair" 1

  ; Register cloudstreamrepo:// links so browser/repo links can open Streamix.
  WriteRegStr HKCU "Software\Classes\cloudstreamrepo" "" "URL:CloudStream Repository"
  WriteRegStr HKCU "Software\Classes\cloudstreamrepo" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\cloudstreamrepo\DefaultIcon" "" '"$INSTDIR\${APPEXE}",0'
  WriteRegStr HKCU "Software\Classes\cloudstreamrepo\shell\open\command" "" '"$INSTDIR\${APPEXE}" "%1"'
SectionEnd

Section "Uninstall"
  nsExec::ExecToLog 'taskkill /F /IM ${APPEXE} /T'
  Pop $0
  Sleep 400
  Delete "$DESKTOP\Streamix.lnk"
  Delete "$SMPROGRAMS\Streamix\Streamix.lnk"
  Delete "$SMPROGRAMS\Streamix\Uninstall Streamix.lnk"
  RMDir "$SMPROGRAMS\Streamix"
  DeleteRegKey HKCU "${UNINSTKEY}"
  DeleteRegKey HKCU "Software\Streamix"
  DeleteRegKey HKCU "Software\Classes\cloudstreamrepo"
  RMDir /r "$INSTDIR"
  MessageBox MB_YESNO|MB_ICONQUESTION "Also delete your Streamix app data?$\n$\nThis removes settings, profiles, watch history and installed extensions. Choose No to keep them for a future install." IDNO skipData
  RMDir /r "$APPDATA\com.streamix\Streamix"
skipData:
SectionEnd
