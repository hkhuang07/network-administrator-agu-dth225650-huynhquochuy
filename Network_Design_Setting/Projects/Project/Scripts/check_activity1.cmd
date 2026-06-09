@ECHO OFF
SETLOCAL ENABLEDELAYEDEXPANSION

::========================================================================================
:: SCRIPT KIEM TRA HOAT DONG CLIENT
:: Trien khai qua Task Scheduler tren Server (Lap lai 5 phut)
::========================================================================================

:: Bien cau hinh
SET FILE_DANH_SACH_IP=C:\Clients\clientslist.txt
SET FILE_LOG_TRANG_THAI=C:\ATTENDANCE\Client_Status_Log.txt

:: Lay thoi gian kiem tra hien tai
SET GIO_KIEM_TRA=%TIME%
SET NGAY_KIEM_TRA=%DATE%

ECHO ========================================================== >> "%FILE_LOG_TRANG_THAI%"
ECHO TRANG THAI MAY TRAM THOI DIEM: %NGAY_KIEM_TRA% %GIO_KIEM_TRA% >> "%FILE_LOG_TRANG_THAI%"
ECHO ========================================================== >> "%FILE_LOG_TRANG_THAI%"

:: Kiem tra su ton tai cua danh sach IP
IF NOT EXIST "%FILE_DANH_SACH_IP%" (
    ECHO LOI: Khong tim thay file danh sach Client: "%FILE_DANH_SACH_IP%" >> "%FILE_LOG_TRANG_THAI%"
    GOTO :EOF
)

:: Duyet qua tung IP trong file
FOR /F "tokens=*" %%I IN (%FILE_DANH_SACH_IP%) DO (
    SET IP_KIEM_TRA=%%I

    :: Ping client: 1 lan, timeout 1 giay (1000ms)
    PING -n 1 -w 1000 %%I >NUL 2>&1
    
    :: Kiem tra ERRORLEVEL sau lenh PING
    IF ERRORLEVEL 1 (
        ECHO IP !IP_KIEM_TRA! - TRANG THAI: OFFLINE >> "%FILE_LOG_TRANG_THAI%"
    ) ELSE (
        ECHO IP !IP_KIEM_TRA! - TRANG THAI: ONLINE >> "%FILE_LOG_TRANG_THAI%"
    )
)

ECHO. >> "%FILE_LOG_TRANG_THAI%"
GOTO :EOF