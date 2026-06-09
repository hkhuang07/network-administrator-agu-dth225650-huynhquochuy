@echo off
setlocal enabledelayedexpansion

rem Xóa folder c? n?u t?n t?i
if exist makefile_folder rmdir /s /q makefile_folder

rem 1. T?o th? m?c makefile_folder
md makefile_folder

rem 2. Di chuy?n vào th? m?c makefile_folder
cd makefile_folder

rem 3. T?o 30 th? m?c và t?p tin makefile bên trong
for /l %%i in (1, 1, 30) do (
    md "FO%%i"
    echo. > "FO%%i\makefile"
)

rem 4. ??i tên các th? m?c có i chia h?t cho 3
rem    L?u ý: trong batch, %i trong vòng l?p c?n ???c vi?t là %%i
for /l %%i in (3, 3, 30) do (
    if exist "FO%%i" (
        rename "FO%%i" "RENAMED_%%i"
    )
)

echo.
echo Da hoan thanh viec tao va doi ten cac thu muc.
echo.
pause