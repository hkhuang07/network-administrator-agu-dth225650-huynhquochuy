@ECHO OFF
SETLOCAL ENABLEDELAYEDEXPANSION

::========================================================================================
:: SCRIPT KIEM TRA HOAT DONG CLIENT
:: KHAC PHUC LOI LOGIC: Client OFF nhung bao ONLINE (Loi ARP Cache)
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

ARP -d >NUL 2>&1

NET STOP "TCP/IP NetBIOS Helper" >NUL 2>&1
NET START "TCP/IP NetBIOS Helper" >NUL 2>&1

FOR /F "tokens=*" %%I IN (%FILE_DANH_SACH_IP%) DO (
    SET IP_KIEM_TRA=%%I

    PING -n 3 -w 500 %%I >NUL 2>&1
    
    IF ERRORLEVEL 1 (
        ECHO IP !IP_KIEM_TRA! - TRANG THAI: OFFLINE >> "%FILE_LOG_TRANG_THAI%"
    ) ELSE (
        ECHO IP !IP_KIEM_TRA! - TRANG THAI: ONLINE >> "%FILE_LOG_TRANG_THAI%"
    )  
)

ECHO. >> "%FILE_LOG_TRANG_THAI%"
GOTO :EOF