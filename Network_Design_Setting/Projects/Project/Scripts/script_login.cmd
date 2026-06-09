@ECHO OFF
SETLOCAL ENABLEDELAYEDEXPANSION

::========================================================================================
:: SCRIPT LOGIN CHAM CONG (LUU TONG PHUT TU DAU NAM)
:: Tinh toan thoi diem login thanh tong so phut de xu ly qua ngay/thang/nam
::========================================================================================

:: Bien cau hinh
SET TEN_USER=%USERNAME%
SET THU_MUC_TAM=C:\Temp
SET FILE_PHUT_BAT_DAU=%THU_MUC_TAM%\PHUT_BAT_DAU_%TEN_USER%.log
SET FILE_NGAY_GOC=%THU_MUC_TAM%\NGAY_GIO_GOC_%TEN_USER%.log

:: Tao thu muc tam thoi
IF NOT EXIST "%THU_MUC_TAM%" (
    MD "%THU_MUC_TAM%"
)

:: 1. LAY VA CHUAN HOA GIO PHUT HIEN TAI
:: Su dung ECHO|TIME de lay thoi gian khong co dau nhac (~) cua he thong
FOR /F "tokens=1,2,3,4" %%A IN ('ECHO^|TIME') DO (
    SET CHUOI_GIO_TIME=%%B
)
FOR /F "tokens=1,2 delims=:" %%H IN ("%CHUOI_GIO_TIME%") DO (
    SET GIO_GOC=%%H
    SET PHUT_GOC=%%I
)

:: Chuan hoa AM/PM va so 0 dung dau (XU LY DANG 12 GIO AM/PM)
IF "%GIO_GOC:~0,1%" EQU " " SET GIO_GOC=%GIO_GOC:~1,1%
IF "%PHUT_GOC:~-2%" EQU "PM" IF NOT "%GIO_GOC%" EQU "12" SET /A GIO_GOC=!GIO_GOC!+12
IF "%PHUT_GOC:~-2%" EQU "AM" IF "%GIO_GOC%" EQU "12" SET GIO_GOC=0

SET /A PHUT_TRONG_NGAY = %GIO_GOC%*60 + %PHUT_GOC:~0,2%

:: 2. LAY NGAY THANG NAM HIEN TAI (PHU HOP VOI DINH DANG MM/DD/YYYY)
FOR /F "tokens=2,3,4 delims=/ " %%X IN ('DATE /T') DO (
    SET THANG=%%X
    SET NGAY=%%Y
    SET NAM=%%Z
)
:: Ghi thong tin thoi diem dang nhap goc (de hien thi trong log)
ECHO %DATE% %TIME% > "%FILE_NGAY_GOC%"

:: 3. TINH TONG SO PHUT (Cong thuc don gian cho do an)
SET /A TONG_PHUT_NGAY = %NGAY%*24*60 + %THANG%*30*24*60 + %NAM%*360*24*60
SET /A TONG_PHUT_BAT_DAU = %TONG_PHUT_NGAY% + !PHUT_TRONG_NGAY!

:: 4. LUU DU LIEU
ECHO !TONG_PHUT_BAT_DAU! > "%FILE_PHUT_BAT_DAU%"

EXIT /B 0