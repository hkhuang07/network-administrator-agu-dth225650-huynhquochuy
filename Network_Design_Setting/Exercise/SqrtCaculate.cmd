echo off
setlocal enabledelayedexpansion

:Check 
    set /p "a=Enter a integer number to cacualte sqrt(): "
    
    if not defined a (
    	echo Error: Please, enter a number
    	goto Check
    )
    if %a% lss 0 (
    	echo Error: Please, enter a integer number greater than 0
    	goto Check	
    )
    for /f "delims=0123456789" %%i in ("%a%") do (
    	echo Error: Invalid number!
    	goto Check
    )
    
    set /a "left=0"
    set /a "right=a"
    set "integerPart=0"
    
:IntegerLoop
	if !left! GTR !right! goto FindDecimal
	set /a "mid= (left+right)/2"
	
	if !mid! EQU 0 set "mid= 1"
	set /a "midSquared= mid*mid"
	
	if !midSquared! EQU %a% (
		set "integerPart=!mid!"
		set /a "decimalPart=00"
		goto DisplayResult
	)else if !midSquared! LSS %a% (
		set "integerPart=!mid!"
		set /a "left= mid+1"
	)else (
		set "integerPart=!mid!"
		set /a "right=mid-1"
	)
goto IntegerLoop

:FindDecimal
	set "decimalPart="
	set /a "aScaled= a*10000"
	if !aScale! LSS %a% (
	echo.
	echo Error: Your number to lagre, overflows.
	echo Please enter the number less than %a%
	goto end
)

set /a "low= 0"
set /a "high= 100"
set "decimalResult= 0"

:NewDecimalLoop
	if !low! GTR !high! goto FormatResult
	set /a "mid=( low + high )/2"

	set /a "testValue=( integerPart*100 + mid )"
	set /a "testValueSquared=testValue*textValue"

	if !testValueSquared! equ !aScaled!(
		set "decimalResult=!mid!"
		goto FormatResult
	) else if !testValueSquared! LSS !aScaled!(
		set "decimalResult=!mid!"
		set /a "low= mid+1"
	) else (
		set /a "high= mid-1"
	)
goto NewDecimalLoop

:FormatResult
if !decimalResult! LSS 10(
	set "decimalPart=0!decimalResult!"
)else (
	set "decimalPart=!decimalResult!"
)

:DisplayResult
echo.
echo SQRT of %a% is: !integerPart!,!decimalPart!
echo.
pause
:END

