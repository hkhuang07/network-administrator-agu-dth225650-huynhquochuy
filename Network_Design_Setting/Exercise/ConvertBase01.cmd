@echo off
setlocal enabledelayedexpansion

rem --- Kiem tra du lieu dau vao ---
if "%1" == "" (
    echo Loi: Vui long nhap mot so nguyen duong.
    goto end
)
for /f "delims=0123456789" %%i in ("%1") do (
    echo Loi: Du lieu nhap vao khong hop le.
    goto end
)

set /a "num=%1"
set "binary_result="

if %num% equ 0 (
    set "binary_result=0"
    goto DISPLAY
)

rem --- Vong lap de chuyen doi tu he 10 sang he 2 ---
:LOOP
    set /a "remainder=num %% 2"
    set /a "num=num / 2"
    
    rem Ghep ket qua tu phai qua trai
    set "binary_result=!remainder!!binary_result!"
    
    if %num% equ 0 goto DISPLAY
    goto LOOP

:DISPLAY
echo.
echo === Ket qua chuyen doi sang he 2: !binary_result! ===
echo.
pause
:end