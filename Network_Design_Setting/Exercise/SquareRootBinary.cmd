@Echo OFF
Setlocal EnableDelayedExpansion

rem MAIN PROGRAM
Set /p num=Enter the number you want to squareroot:

Set /a num_scaled=!num!*1000000

Set /a low=0
Set /a root=0

if !num! LSS 1 (
    Set /a high=1000 
) else (
    Set /a high=!num!000 
)
if !num! EQU 0 Set /a high=1 rem Xử lý trường hợp num=0

:BINARY_SEARCH_LOOP
    if !low! GTR !high! goto END_SEARCH
    
    Set /a mid=(!low! + !high!) / 2
    if !mid! EQU 0 Set /a mid=1
    
    Set /a squared=!mid! * !mid! 
    
    if !squared! EQU !num_scaled! (
        Set /a root=!mid!
        goto END_SEARCH
    ) else if !squared! LSS !num_scaled! (
        Set /a root=!mid!
        Set /a low=!mid! + 1
    ) else (
        Set /a high=!mid! - 1
    )
    
    Set /a loop_count+=1
    if !loop_count! GTR 60 goto END_SEARCH

Goto BINARY_SEARCH_LOOP

:END_SEARCH
Set "str_root=!root!"

:ADD_LEADING_ZEROS_FIX
if not defined str_root (
    Set "str_root=0"
)
if "!str_root!" LSS "1000" (
    if not "!str_root:~3,1!"=="" goto FORMAT_RESULT
    Set "str_root=0!str_root!"
    Goto ADD_LEADING_ZEROS_FIX
)

:FORMAT_RESULT
Set "int_part=!str_root:~0,-3!"
Set "dec_part=!str_root:~-3!"

if "!int_part!"=="" Set "int_part=0"

Set "result_display=!int_part!.!dec_part!"

Echo.
Echo The square root of !num! is: !result_display!

Endlocal