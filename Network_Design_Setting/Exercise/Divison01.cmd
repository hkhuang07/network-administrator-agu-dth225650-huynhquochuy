rem @Echo off
set /p dividend=-Enter divident: 
set /p divisor=-Enter divisor:
set /p odd=-Enter odd: 

set /a div= %dividend%
set /a dis= %divisor%
set /a odd= %odd% 

:ODD
    IF %odd% EQU 0 goto :ENDODD
    set /a div=%div%*10
    set /a odd=%odd%-1
    goto ODD
:ENDODD

echo %div%  
set /a result=%div%/%dis%
set resultstr= %result%
echo resultstr
Goto EXIT
:LOOP
    if %l% == 0 goto ENDLOOP
    
    goto LOOP
:ENDLOOP

:EXIT
pause
