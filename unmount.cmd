set let=O
TASKKILL /IM firefox.exe /F /T
TASKKILL /IM FirefoxPortable.exe /F /T
TASKKILL /IM telegram.exe /F /T
DEL /F /Q "%USERPROFILE%\Desktop\Firefox_A.lnk"
DEL /F /Q "%USERPROFILE%\Desktop\Telegram_A.lnk"
DEL /F /Q "%USERPROFILE%\Desktop\Unmount.lnk"
.\files\VeraCrypt-x64.exe /q /s /d %let% /f
TIMEOUT /T 1 /NOBREAK
.\files\VeraCrypt-x64.exe /q /s /d %let% /f