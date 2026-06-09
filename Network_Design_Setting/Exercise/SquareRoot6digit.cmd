@Echo OFF
Setlocal EnableDelayedExpansion

Echo.
Echo Tinh can bac hai voi 6 chu so thap phan.
Set /p num=Nhap so can khai can (Max 2000): 

if "!num!" equ "" set "num=0"
if "!num!" equ "0" (
    Echo Can bac hai cua 0 la: 0.000000
    Exit /b
)

Set /a scale3_pow=1000
Set /a num_scaled_3=!num! * 1000000 
if !num_scaled_3! LSS !num! (
    Echo Loi: So nhap vao qua lon.
    Exit /b
)

Set /a low=0
Set /a root_scaled_3=0
Set /a high_max=46340

Set /a high=!num_scaled_3!/1000 
if !high! LSS 1000 Set /a high=1000
if !high! GTR !high_max! Set /a high=!high_max!

Set /a loop_count=0
:BINARY_SEARCH_LOOP
    if !low! GTR !high! goto END_SEARCH
        Set /a mid=(!low! + !high!) / 2
    if !mid! EQU 0 Set /a mid=1
        Set /a squared=!mid! * !mid! 
    if !squared! EQU !num_scaled_3! (
        Set /a root_scaled_3=!mid!
        goto END_SEARCH
    ) else if !squared! LSS !num_scaled_3! (
        Set /a root_scaled_3=!mid!
        Set /a low=!mid! + 1
    ) else (
        Set /a high=!mid! - 1
    )
    
    Set /a loop_count+=1
    if !loop_count! GTR 60 goto END_SEARCH

Goto BINARY_SEARCH_LOOP

:END_SEARCH
Set "str_root_3=!root_scaled_3!"
if not defined str_root_3 set "str_root_3=0"
Set "str_root_3=000!str_root_3!"

:FORMAT_ROOT_3
Set "int_part=!str_root_3:~0,-3!"
Set "dec_part_1=!str_root_3:~-3!"
if "!int_part!"=="" Set "int_part=0"

:TRIM_INT_ZERO_3
if "!int_part:~0,1!"=="0" (
    if not "!int_part!"=="0" set "int_part=!int_part:~1!"
    if "!int_part!"=="" set "int_part=0"
    if "!int_part:~0,1!"=="0" goto TRIM_INT_ZERO_3
)

Set /a num_approx_sq=!root_scaled_3! * !root_scaled_3!
Set /a remainder=!num_scaled_3! - !num_approx_sq!
Set /a current_root_scaled=!root_scaled_3!

Set "next_digits="
Set /a total_digits_to_find=3

:MANUAL_CALC_LOOP
    if !total_digits_to_find! EQU 0 goto DISPLAY_FINAL_RESULT
        Set /a current_remainder=!remainder! * 100
        Set /a current_divisor_base=2 * !current_root_scaled! * 10
        Set /a next_digit=9
    :FIND_NEXT_DIGIT
        if !next_digit! LSS 0 Set /a next_digit=0 & goto END_FIND_DIGIT
                Set /a test_divisor=!current_divisor_base! + !next_digit!
                Set /a test_value=!test_divisor! * !next_digit!
        if !test_value! LSS 0 (
            Set /a next_digit=0
            goto END_FIND_DIGIT
        )
        if !test_value! LEQ !current_remainder! (
            goto END_FIND_DIGIT
        )
        Set /a next_digit-=1
        goto FIND_NEXT_DIGIT
    :END_FIND_DIGIT
        Set "next_digits=!next_digits!!next_digit!"
        Set /a remainder_subtrahend=!test_divisor! * !next_digit!
        Set /a remainder=!current_remainder! - !remainder_subtrahend!
        Set /a current_root_scaled=!current_root_scaled! * 10 + !next_digit!
        Set /a total_digits_to_find-=1
    goto MANUAL_CALC_LOOP

:DISPLAY_FINAL_RESULT
Set "final_result=!int_part!.!dec_part_1!!next_digits!"

Echo.
Echo Can bac hai cua !num! la: !final_result! 

Endlocal