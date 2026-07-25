@echo off
set let=O
set /a attempts=0
set max_attempts=30

rem Запуск VeraCrypt и ожидание закрытия процесса монтирования
start /wait .\files\VeraCrypt-x64.exe /hash sha-512 /l %let% /v do.vc /q

echo Ожидание появления диска %let%: ...

:CHECK_LOOP
rem Проверяем существование папки с иконками на виртуальном диске
if exist "%let%:\000\icon\" (
    goto FOUND
)

rem Увеличиваем счетчик попыток на 1
set /a attempts+=1

rem Если лимит времени исчерпан, переходим к ошибке
if %attempts% geq %max_attempts% (
    goto TIMEOUT_ERROR
)

rem Если папка еще не появилась, ждем 1 секунду и проверяем снова
timeout /t 1 /nobreak >nul
goto CHECK_LOOP

:FOUND
echo Диск готов. Копируем ярлыки...

COPY /Y "%let%:\000\icon\Unmount.lnk" "%USERPROFILE%\Desktop\"
TIMEOUT /T 1 /NOBREAK
COPY /Y "%let%:\000\icon\Telegram_A.lnk" "%USERPROFILE%\Desktop\"
TIMEOUT /T 1 /NOBREAK
COPY /Y "%let%:\000\icon\Firefox_A.lnk" "%USERPROFILE%\Desktop\"

echo Все ярлыки успешно скопированы.
goto END

:TIMEOUT_ERROR
echo [ОШИБКА] Время ожидания истекло! Диск %let%: не был смонтирован за %max_attempts% сек.
echo Копирование файлов отменено.
pause

:END