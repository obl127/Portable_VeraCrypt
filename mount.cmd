set let=O
start /wait .\files\VeraCrypt-x64.exe /hash sha-512 /l %let% /v do.vc /q
TIMEOUT /T 6 /NOBREAK
COPY /Y "%let%:\000\icon\Unmount.lnk" "%USERPROFILE%\Desktop\"
TIMEOUT /T 3 /NOBREAK
COPY /Y "%let%:\000\icon\Telegram_A.lnk" "%USERPROFILE%\Desktop\"
TIMEOUT /T 2 /NOBREAK
COPY /Y "%let%:\000\icon\Firefox_A.lnk" "%USERPROFILE%\Desktop\"