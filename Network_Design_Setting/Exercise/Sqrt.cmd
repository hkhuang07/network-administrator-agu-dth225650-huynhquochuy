@echo off
setlocal enabledelayedexpansion

:Check
set /p "a=Nhap mot so nguyen de tinh can bac hai: "

rem --- Kiem tra dau vao hop le ---
if not defined a (
    echo Loi: Vui long nhap mot so.
    goto Check
)
for /f "delims=0123456789" %%i in ("%a%") do (
    echo Loi: Vui long nhap mot so nguyen khong am.
    goto Check
)
if %a% lss 0 (
    echo Loi: Vui long nhap mot so nguyen khong am.
    goto Check
)

rem --- Phan 1: Tim phan nguyen bang tim kiem nhi phan ---
set /a "low=0"
set /a "high=a"
set "integer_part=0"

:IntegerLoop
    if !low! gtr !high! goto FindDecimal
    
    set /a "mid=(low + high) / 2"
    if !mid! equ 0 set "mid=1"
    set /a "mid_squared=mid * mid" 

    if !mid_squared! equ %a% (
        set "integer_part=!mid!"
        set "decimal_part=00"
        goto DisplayResult
    ) else if !mid_squared! lss %a% (
        set "integer_part=!mid!"
        set /a "low=mid + 1"
    ) else (
        set /a "high=mid - 1"
    )
goto IntegerLoop

rem --- Phan 2: Tim phan thap phan voi cach tiep can moi ---
:FindDecimal
set "decimal_part="
rem Nhan so a voi 10000 de tim 2 chu so thap phan
set /a "a_scaled=a * 10000"
if !a_scaled! lss %a% (
    echo.
    echo Loi: So ban nhap qua lon, da xay ra loi tran so.
    echo Vui long nhap mot so nho hon %a%.
    goto end
)

set /a "low=0"
set /a "high=100"
set "decimal_result=0"

:NewDecimalLoop
    if !low! gtr !high! goto FormatResult
    
    set /a "mid=(low + high) / 2"
    
    rem Tao gia tri thu voi phan nguyen va phan thap phan
    set /a "test_value=(integer_part * 100 + mid)"
    set /a "test_value_squared=test_value * test_value"

    if !test_value_squared! equ !a_scaled! (
        set "decimal_result=!mid!"
        goto FormatResult
    ) else if !test_value_squared! lss !a_scaled! (
        set "decimal_result=!mid!"
        set /a "low=mid + 1"
    ) else (
        set /a "high=mid - 1"
    )
goto NewDecimalLoop

:FormatResult
rem Dinh dang ket qua de luon hien thi du 2 chu so thap phan
if !decimal_result! lss 10 (
    set "decimal_part=0!decimal_result!"
) else (
    set "decimal_part=!decimal_result!"
)

rem --- Hien thi ket qua ---
:DisplayResult
echo.
echo Can bac hai cua %a% la: !integer_part!,!decimal_part!
echo.
pause
:END