@Echo off
setlocal enabledelayedexpansion
echo ---Convert Base form Decimal programming---
echo ---Enter Inputdata: 

:LOOP1
    set /p n=- Enter number want to convert (decimal base): 
    if %n% LSS 0 goto LOOP1

:LOOP2
    set /p k=-Enter the base want to convert:
    if %k% LSS 2 goto LOOP2

set result=
if %k% LEQ 10 (set i=) else (set i=:)

set /a j=%n%
set /a count=1
echo ---Caculating---

:WHILE
    if %j% EQU 0 goto EXIT
    echo ---Loop %count% th---
    
    echo ---Step 1: Get number division by base storage temp variable---
    set /a temp= %j%-%j%/%k%*%k%
    
    echo ---Step 2: Enter temp variable and : sign in result
    set result=!i!!temp!!result!
    
    echo ---Step 3: Update j variable value:
    set /a j=%j%/%k%
    echo --- Uppdate count variable---
    set /a count=%count%+1
goto WHILE

:EXIT
echo ---Result---
echo ---%k% Base Value is :!result!
pause
