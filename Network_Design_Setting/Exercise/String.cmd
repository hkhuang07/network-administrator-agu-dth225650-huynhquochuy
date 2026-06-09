@Echo OFF
set /p str= Enter string:

call :strLen str strlen
echo length of string is: %strlen%
set /a count=1
:WHILE
	IF %count% GTR %strlen% goto EXIT
	echo %str:~0,-%count%%
	set /a count= %count%+1
goto WHILE

rem echo String is %strlen% characters long 
:EXIT /b


rem lenghttring 
:strLen
setlocal enabledelayedexpansion

set len=0

:strLen_Loop
    if not "!%1:~%len%!"=="" set /A len+=1 & goto :strLen_Loop
(endLocal & set %2=%len%)


rem test string
rem echo %str:~-1%
rem echo %str:~0,-1%