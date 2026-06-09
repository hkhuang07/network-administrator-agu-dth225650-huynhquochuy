@Echo off
setlocal enabledelayedexpansion
echo === Convert base from the decimal programming===

:Inputnumber
    set /p number=- Enter the number to conver (decimal base):
    IF %number% LSS goto Inputnumber
    
:Inputbase:
    set /p base=- Enter the base to convert:
    if %base% LSS 0 goto Inputbase

set resutl=
set /a k=%base%
set /a temp=%number%
set count=0;

rem display for number which greather than 2 digit
IF %k% LEQ 10 (set i=) else (set i:=)

echo === Caculate ===
:WHILE
    if %temp% EQU 0 goto ENDWHILE
    set /a tmp=%temp%*%temp% / %k%*%k%
    set resutl= !i!!tmp!!resutl!
    set /a temp=%temp%/%k%
    set /a count=%count%+1
    goto WHILE
    
:ENDWHILE
echo === RESULT ===
echo number of loop: %count%
echo The result when covert %number% to %base% is: %result%
pause