@Echo OFF
setlocal
set num= %1
set ex= %2
set /a result=1

:WHILE
if %ex% EQU 0 Goto HIENTHI
Set /a result= %result%*%num%
Set /a ex= %ex%-1
Goto WHILE
:HIENTHI
@Echo Result = %result%
pause
Endlocal