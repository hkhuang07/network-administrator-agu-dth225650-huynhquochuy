@echo off
setlocal enabledelayedexpansion

Set /p "num=Enter a number: "
Set /p "base=Enter a base (2-16): "

rem --- Input validation ---
if not defined num (
    echo Error: No number was entered.
    goto end
)
if not defined base (
    echo Error: No base was entered.
    goto end
)
if %base% LSS 2 (
    echo Error: The base must be 2 or greater.
    goto end
)

rem --- Conversion logic ---
set "result="
set "hex_digits=0123456789ABCDEF"

:Loop
    set /a "remainder=num %% base"
    set /a "num=num / base"
    
    rem Get the character corresponding to the remainder
    set "digit=!hex_digits:~%remainder%,1!"
    
    rem Prepend the new digit to the result string
    set "result=!digit!!result!"

    IF !num! EQU 0 goto Display 
    goto Loop

:Display
echo.
echo Conversion Result: !result!
echo.
pause
:end