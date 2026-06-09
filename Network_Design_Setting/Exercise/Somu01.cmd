@Echo OFF
setlocal
set /p so=Nhap so:
set /p mu=Nhap so mu:
set /a kq=1
:WHILE
    if %mu% EQU 0 Goto HIENTHI
    Set /a kq =%kq%*%so%
    Set /a mu=%mu%-1
    Goto WHILE
:HIENTHI
@Echo Ket Qua = %kq%
pause
Endlocal
