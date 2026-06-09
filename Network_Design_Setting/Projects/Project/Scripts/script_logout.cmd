@ECHO OFF
SETLOCAL ENABLEDELAYEDEXPANSION

::========================================================================================
:: SCRIPT LOGOUT CHAM CONG (TINH TOAN TONG PHUT)
:: Khac phuc loi tinh toan thoi gian qua ngay/thang/nam
:: Su dung phuong phap tinh Tong Phut tu dau nam
::========================================================================================

:: Bien cau hinh va duong dan
SET TEN_USER=%USERNAME%
SET TEN_MAY=%COMPUTERNAME%
SET THU_MUC_TAM=C:\Temp
SET FILE_PHUT_BAT_DAU=%THU_MUC_TAM%\PHUT_BAT_DAU_%TEN_USER%.log
SET FILE_NGAY_GOC=%THU_MUC_TAM%\NGAY_GIO_GOC_%TEN_USER%.log
SET DIA_CHI_SERVER=\\192.168.184.2
SET TEN_THU_MUC_SHARE=ATTENDANCE
SET DUONG_DAN_SHARE=%DIA_CHI_SERVER%\%TEN_THU_MUC_SHARE%
SET FILE_LOG_SERVER=%DUONG_DAN_SHARE%\LOG_CHAM_CONG_%TEN_MAY%.txt

:: Kiem tra file log tam thoi
IF NOT EXIST "%FILE_PHUT_BAT_DAU%" GOTO :KHONG_TIM_THAY_LOG

:: 1. DOC TONG PHUT DANG NHAP VA THOI DIEM GOC
SET /P PHUT_BAT_DAU=<"%FILE_PHUT_BAT_DAU%"
SET /P LOGIN_GOC=<"%FILE_NGAY_GOC%"

:: 2. TINH TONG PHUT HIEN TAI (LOGOUT)
:: Lay gio phut hien tai
FOR /F "tokens=1,2,3,4" %%A IN ('ECHO^|TIME') DO (
    SET GIO_THUONG=%%B
)
FOR /F "tokens=1,2 delims=:" %%H IN ("%GIO_THUONG%") DO (
    SET GIO_HIEN_TAI=%%H
    SET PHUT_GOC_HIEN_TAI=%%I
)

:: Chuan hoa dinh dang (XU LY AM/PM)
IF "%GIO_HIEN_TAI:~0,1%" EQU " " SET GIO_HIEN_TAI=%GIO_HIEN_TAI:~1,1%
IF "%PHUT_GOC_HIEN_TAI:~-2%" EQU "PM" IF NOT "%GIO_HIEN_TAI%" EQU "12" SET /A GIO_HIEN_TAI=!GIO_HIEN_TAI!+12
IF "%PHUT_GOC_HIEN_TAI:~-2%" EQU "AM" IF "%GIO_HIEN_TAI%" EQU "12" SET GIO_HIEN_TAI=0

SET /A PHUT_TRONG_NGAY_HT = %GIO_HIEN_TAI%*60 + %PHUT_GOC_HIEN_TAI:~0,2%

:: Lay ngay thang nam hien tai
FOR /F "tokens=2,3,4 delims=/ " %%X IN ('DATE /T') DO (
    SET THANG_HT=%%X
    SET NGAY_HT=%%Y
    SET NAM_HT=%%Z
)

:: Tinh tong phut hien tai (Logout)
SET /A TONG_PHUT_NGAY_HT = %NGAY_HT%*24*60 + %THANG_HT%*30*24*60 + %NAM_HT%*360*24*60
SET /A TONG_PHUT_HIEN_TAI = !TONG_PHUT_NGAY_HT! + !PHUT_TRONG_NGAY_HT!

:: 3. TINH TONG THOI GIAN DA SU DUNG
SET /A TONG_PHUT_SU_DUNG = !TONG_PHUT_HIEN_TAI! - !PHUT_BAT_DAU!

::========================================================================================
:: GHI LOG RA FILE .TXT (KEY-VALUE)
::========================================================================================

IF NOT EXIST "%DUONG_DAN_SHARE%" GOTO :LOI_SHARE_SERVER

:: Ghi thong tin log vao file TXT
(
ECHO ===========================================
ECHO THOI_DIEM_GHI_LOG: %DATE% %TIME%
ECHO TEN_NGUOI_DUNG: !TEN_USER!
ECHO TEN_MAY_TRAM: !TEN_MAY!
ECHO THOI_DIEM_LOGIN: !LOGIN_GOC!
ECHO THOI_DIEM_LOGOUT: %DATE% %TIME%
ECHO TONG_THOI_GIAN_SU_DUNG_PHUT: !TONG_PHUT_SU_DUNG!
ECHO ===========================================
) >> "%FILE_LOG_SERVER%"

:: Xoa file log tam thoi tren Client sau khi hoan tat
DEL "%FILE_PHUT_BAT_DAU%"
DEL "%FILE_NGAY_GOC%"

GOTO :EOF

:KHONG_TIM_THAY_LOG
ECHO ERROR: Khong tim thay file log phut bat dau (%FILE_PHUT_BAT_DAU%). Khong the cham cong. >> C:\Temp\logout_error_log.txt
GOTO :EOF

:LOI_SHARE_SERVER
ECHO ERROR: Khong truy cap duoc thu muc chia se tren Server (%DUONG_DAN_SHARE%). Khong the ghi log. >> C:\Temp\logout_error_log.txt
GOTO :EOF