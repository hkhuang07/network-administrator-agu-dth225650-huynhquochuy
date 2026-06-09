@echo off
echo tim boi chung nho nhat cua hai so(a,b)
:NhapA
set /p a=Nhap so a (a lon hon 0):
if %a% LEQ 0 (
	goto NhapA
)
:NhapB
set /p b=Nhap so b (b lon hon 0):
if %b% LEQ 0 (
	goto NhapB
)

set tmpa=%a%
set tmpb=%b%
:vonglap
if %tmpa% == %tmpb% (
	set x=%tmpa%
	goto end
)
if %tmpa% LSS %tmpb% (
set /a tmpa=tmpa+a
goto vonglap
)
if %tmpb% LSS %tmpa% (
set /a tmpb=tmpb+b
goto vonglap
)

:end
echo boi chung nho nhat cua %a% va %b% la: %x%
pause
