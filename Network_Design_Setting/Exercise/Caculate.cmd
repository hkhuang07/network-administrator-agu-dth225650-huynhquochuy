@Echo off
Setlocal EnableDelayedExpansion

rem MAIN PROGRAM

Set /p num1=Enter number 1:
Set /p num2=Enter number 2:

echo !num1!|findstr "\." >nul || set num1=!num1!.00
echo !num2!|findstr "\." >nul || set num2=!num2!.00

Echo ---------------------------

Set /a count=0
Set num_temp=!num1!
Call :COUNTDECIMAL
Set /a count1=!count!

Set /a count=0
Set num_temp=!num2!
Call :COUNTDECIMAL
Set /a count2=!count!

Echo Test length decimal part of %num1% is: !count1!, Decimal part of %num2% is: !count2!
Echo ---------------------------

Set /a a=!count1!
Set /a b=!count2!
Set tmp_num1=%num1:.=%
Set tmp_num2=%num2:.=%
Call :DECIMAL_STANDARDIZATION

Echo After standardization, number 1 is: !tmp_num1!, number 2 is: !tmp_num2!
Echo ---------------------------

Call :ADDITION
Echo ---------------------------
Call :SUBTRACTION
Echo ---------------------------
Call :MULTIPLICATION
Echo ---------------------------
Call :DIVISION
Echo ---------------------------

EXIT /b

rem FUNCTIONS
:COUNTDECIMAL
    if not defined num_temp exit /b
    Set /a count=0
    for /f "tokens=2 delims=." %%i in ("!num_temp!") do set "decimal_part=%%i"
    if defined decimal_part (
        set "temp_part=!decimal_part!"
        :count_loop
        if not "!temp_part!"=="" (
            set /a count+=1
            set "temp_part=!temp_part:~0,-1!"
            goto :count_loop
        )
    )
exit /b

rem Hàm chu?n hóa hai s? th?p phân
:DECIMAL_STANDARDIZATION
    :LoopStandardization
    if !a! EQU !b! goto :EndStandardization
    if !a! LSS !b! (
        Set /a a+=1
        Set tmp_num1=!tmp_num1!0
    ) else (
        Set /a b+=1
        Set tmp_num2=!tmp_num2!0
    )
    goto :LoopStandardization
    :EndStandardization
exit /b
:ADDITION
    Set /a result=!tmp_num1!+!tmp_num2!
    set "decimal_places=!a!"
    Call :DISPLAY_RESULT !result! !decimal_places!
    Echo The addition of %num1% and %num2% is: !result_display!
Exit /b

:SUBTRACTION
    Set /a result=!tmp_num1!-!tmp_num2!
    set "decimal_places=!a!"
    Call :DISPLAY_RESULT !result! !decimal_places!
    Echo The subtraction of %num1% and %num2% is: !result_display!
Exit /b

:MULTIPLICATION
    Set /a result=!tmp_num1!*!tmp_num2!
    Set /a decimal_places=!count1!+!count2!
    Call :DISPLAY_RESULT !result! !decimal_places!
    Echo The multiplication of %num1% and %num2% is: !result_display!
Exit /b

:DIVISION
    Set /a scale=100
    Set /a dividend=!tmp_num1!*!scale!
    Set /a result=!dividend!/!tmp_num2!
    Set /a decimal_places=2
    Call :DISPLAY_RESULT !result! !decimal_places!
    Echo The division of %num1% by %num2% is: !result_display!
Exit /b
:DISPLAY_RESULT
    setlocal EnableDelayedExpansion
    set "result_val=%~1"
    set "places=%~2"
    
    set "sign="
    if "!result_val:~0,1!"=="-" (
        set "sign=-"
        set "result_val=!result_val:~1!"
    )
    
    set "len=0"
    set "temp_val=!result_val!"
    :len_loop
    if not "!temp_val!"=="" (
        set /a "len+=1"
        set "temp_val=!temp_val:~1!"
        goto :len_loop
    )
    
    set /a "int_part_len=!len!-!places!"
    
    if !int_part_len! LEQ 0 (
        set "int_part=0"
        set "dec_part=!result_val!"
        set /a "zeros_to_add=!places!-!len!"
        for /l %%L in (1,1,!zeros_to_add!) do set "dec_part=0!dec_part!"
    ) else (
        set "int_part=!result_val:~0,%int_part_len%!"
        set "dec_part=!result_val:~%int_part_len%!"
    )
    
    if "!dec_part!"=="" (
        set "dec_part="
        for /l %%L in (1,1,!places!) do set "dec_part=!dec_part!0"
    )

    rem Lo?i b? các s? 0 ? cu?i
    :trim_zeros
    if "!dec_part:~-1!" == "0" (
        set "dec_part=!dec_part:~0,-1!"
        goto :trim_zeros
    )
    if "!dec_part!" == "" set "dec_part=0"

    set "formatted_result=!sign!!int_part!.!dec_part!"
    
    endlocal & set "result_display=%formatted_result%"
exit /b