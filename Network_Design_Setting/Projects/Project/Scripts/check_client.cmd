@ECHO OFF
SETLOCAL

SET CLIENT_LIST=C:\clients.txt

SET CHECK_LOG=C:\ATTENDANCE\Client_Status_Log.txt

SET CHECK_TIME=%DATE% %TIME%

ECHO ========================================================== >> "%CHECK_LOG%"
ECHO Client Status Check at: %CHECK_TIME% >> "%CHECK_LOG%"
ECHO ========================================================== >> "%CHECK_LOG%"

IF NOT EXIST "%CLIENT_LIST%" (
    ECHO ERROR: Client List not found: "%CLIENT_LIST%" >> "%CHECK_LOG%"
    GOTO :EOF
)

FOR /F "tokens=*" %%I IN (%CLIENT_LIST%) DO (
    SET IP=%%I

    PING -n 1 -w 1000 %%I >NUL
    
    IF ERRORLEVEL 1 (
        ECHO %%I - OFFLINE (Connection failed) >> "%CHECK_LOG%"
    ) ELSE (
        ECHO %%I - ONLINE (Connection successful) >> "%CHECK_LOG%"
    )
)

ECHO. >> "%CHECK_LOG%"
GOTO :EOF
