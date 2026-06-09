@Echo OFF
Setlocal EnableDelayedExpansion

rem MAIN PROGRAM
Echo Program to solve the quadratic equation: ax^2 + bx + c=0
Set /p a_str=Enter a (a is not 0):
Set /p b_str=Enter b:
Set /p c_str=Enter c:

Set /a a=%a_str%
Set /a b=%b_str%
Set /a c=%c_str%

rem Check for linear equation - Kiểm tra phương trình tuyến tính
rem Phương trình bậc nhất ax + b = 0 khi a = 0
if !a! EQU 0 ( 
    if !b! EQU 0 (
        rem Phương trình vô số nghiệm khi a = 0 , b= 0 và c = 0
        if !c! EQU 0 (
            Echo The equation has infinite solutions.
        ) else (
            Echo The equation has no solution.
        )
    ) else (
        rem Solve linear equation - Xử lý phương trình tuyến tính
        Set /a x_linear_numerator=-!c! * 100
        Set /a x_linear_denominator=!b!
        Set /a x_linear_val=!x_linear_numerator! / !x_linear_denominator!
        Call :DISPLAY_RESULT !x_linear_val! 2
        Echo The equation is linear with a single root: x = !result_display!
    )
    Exit /b
)

rem Calculate Delta
Set /a delta_b_squared=!b! * !b!
Set /a delta_4ac=4 * !a! * !c!
Set /a delta=!delta_b_squared! - !delta_4ac!
Echo Delta=!delta!

rem Check Delta - Phương trình vô nghiệm
if !delta! LSS 0 (
    Echo The equation has no real roots.
    Exit /b
)

rem Check Delta - Phương trình có nghiệm kép
if !delta! EQU 0 (
    Set /a x1_numerator=-!b! * 100
    Set /a x1_denominator=2 * !a!
    Set /a x1_val=!x1_numerator! / !x1_denominator!
    Call :DISPLAY_RESULT !x1_val! 2
    Echo The equation has a double root: x1 = x2 = !result_display!
    Exit /b
)

rem Calculate roots for Delta > 0 
rem Tính căn bậc hai
Echo The equation has two distinct real roots.
Call :SQRT !delta!
Set /a sqrt_delta_val=!sqrt_result!
rem Phương trình 2 nghiệm phân biệt
Set /a x1_numerator=(-!b! * 100) + !sqrt_delta_val!
Set /a x1_denominator=2 * !a!
Set /a x1_val=!x1_numerator! / !x1_denominator!

Set /a x2_numerator=(-!b! * 100) - !sqrt_delta_val!
Set /a x2_denominator=2 * !a!
Set /a x2_val=!x2_numerator! / !x2_denominator!

rem Hiển thị 
Call :DISPLAY_RESULT !x1_val! 2
set "x1_display=!result_display!"
Call :DISPLAY_RESULT !x2_val! 2
set "x2_display=!result_display!"

Echo x1 = !x1_display!
Echo x2 = !x2_display!

EXIT /b

rem Functions

:SQRT
    setlocal EnableDelayedExpansion
    set "number=%~1"
    set /a num_scaled=!number!*10000
    set /a current=0
    :integer_loop
    set /a squared=!current!*!current!
    if !squared! GEQ !num_scaled! (
        set /a current=!current!-1
        goto :end_integer_loop
    )
    set /a current=!current!+1
    goto :integer_loop
    :end_integer_loop
    
    set "sqrt_result=!current!"
    endlocal & set "sqrt_result=%sqrt_result%"
exit /b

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

    :trim_zeros
    if "!dec_part!"=="" (
        set "dec_part=0"
    ) else (
        if "!dec_part:~-1!" == "0" (
            set "dec_part=!dec_part:~0,-1!"
            goto :trim_zeros
        )
    )

    set "formatted_result=!sign!!int_part!.!dec_part!"
    
    endlocal & set "result_display=%formatted_result%"
exit /b