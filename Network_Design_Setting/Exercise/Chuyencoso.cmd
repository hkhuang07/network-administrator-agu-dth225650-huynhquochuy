@echo off
setlocal enabledelayedexpansion
echo --- Chuong trinh chuyen co so 10 ve co so bat ky ---
echo *Note:
echo - Bien n: so co so 10 duoc nhap tu ban phim
echo - Bien k: co so bat ky duoc nhap tu ban phim
echo - Bien kq: ket qua xuat ra dang chuoi
echo - Bien i: dau phan cach neu co so lon hon 10
echo - Bien j: bien dieu kien dung vong lap
echo - Bien tam: luu gia tri tam thoi trong vong lap
echo - Bien dem: dem so lan lap
echo *Nhap du lieu:
:LOOP1
set /p n=- Nhap vao so can chuyen (he 10): 
if %n% LSS 0 goto LOOP1
:LOOP2
set /p k=- Nhap co so can chuyen: 
if %k% LSS 2 goto LOOP2
echo *Khai bao bien:
set kq=
if %k% LEQ 10 (set i=) else (set i=:)
set /a j=%n%
set /a dem=1
echo *Tinh toan ket qua:
:WHILE
    if %j% EQU 0 goto EXIT
    echo *Lan lap thu %dem%:
    echo - B1: Lay so vua nhap chia cho co so luu vao bien tam
    set /a tam=%j%-%j%/%k%*%k%
    echo - B2: Nhap bien tam va dau phan cach vao ket qua
    set kq=!i!!tam!!kq!
    echo - B3: Cap nhat gia tri bien j
    set /a j=%j%/%k%
    echo - B4: Cap nhat bien dem
    set /a dem=%dem%+1
goto WHILE
:EXIT
echo --- Ket qua ---
echo *Gia tri trong he %k% la !kq!
pause 
endlocal