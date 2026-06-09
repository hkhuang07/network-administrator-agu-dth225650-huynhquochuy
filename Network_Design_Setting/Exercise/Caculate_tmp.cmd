rem C?p nh?t l?i ch??ng trình sau t?i ?u hóa x? lý ?o?n ch??ng trình theo yêu c?u:
rem Gi? nguyên ý t??ng ban ??u và logic x? lý c?a hàm DECIMAL_STANDARDIZATION và hàm COUNTDECIMAL
rem T?i ?u hóa logic x? lý cho chính xác h?n
rem Ý t??ng ng??i dùng nh?p vào hai s? th?p phân, ch??ng trình s? chu?n hóa hai s? này b?ng cách kh? d?u . và chu?n hóa v? cùng ?? dài ph?n th?p phân
rem Sau ?ó th?c hi?n các phép toán c?ng, tr?, nhân, chia
rem ? b??c nh?p x? lý sao cho ng??i dùng có th? nh?p ?úng ??nh d?ng th?p phân, n?u h? nh?p s? nguyên (không có d?u .) thì t? ??ng thêm .00 vào sau s? nguyên ?ó. n?u không thì gi? nguyên x? lý hi?n t?i
rem phép nhân hi?n t?i ch?a ?úng, kh?c ph?c v?n ?? sau: 1. nhân hai s? th?p phân thì k?t qu? có s? ch? s? th?p phân b?ng t?ng s? ch? s? th?p phân c?a hai s? ban ??u. 2. Hi?n th? k?t qu? ?úng ??nh d?ng th?p phân (cách hi?n th? hi?n t?i ?ang sai ví d?: result:~0,-3.result:~- 3)
rem phép chia hi?n t?i ch?a ?úng, kh?c ph?c v?n ?? sau: 1. chia hai s? th?p phân thì k?t qu? có s? ch? s? th?p phân b?ng s? ch? s? th?p phân c?a s? b? chia. 2. Hi?n th? k?t qu? ?úng ??nh d?ng th?p phân (cách hi?n th? hi?n t?i ?ang sai ví d?: result:~0,-3.result:~- 3)

@Echo off
Setlocal EnableDelayedExpansion

rem MAIN PROGRAM

rem Input two decimal numbers:
Set /p num1=Enter number 1:
Set /p num2=Enter number 2:

rem Ki?m tra và chu?n hóa ??u vào
Echo !num1! | findstr /R "\." >nul || set num1=!num1!.00
Echo !num2! | findstr /R "\." >nul || set num2=!num2!.00

Echo ---------------------------

rem Tính ?? dài ph?n th?p phân cho hai s?
Set /a count=0
Set num_temp=%num1%
Call :COUNTDECIMAL
Set /a count1=!count!

set /a count=0
set num_temp=%num2%
Call :COUNTDECIMAL
Set /a count2=!count!

rem Hi?n th? k?t qu? ??m th?p phân
Echo Test length decimal part of %num1% is: !count1!, Decimal part of %num2% is: !count2!
Echo ---------------------------

rem Chu?n hóa hai s? th?p phân ?? có cùng ?? dài ph?n th?p phân
Set /a a=!count1!
Set /a b=!count2!
Set tmp_num1=%num1:.=%
Set tmp_num2=%num2:.=%
Call :DECIMAL_STANDARDIZATION
Set max_decimal_places=!a!

rem Hi?n th? k?t qu? chu?n hóa
Echo After standardization, number 1 is: !tmp_num1!, number 2 is: !tmp_num2!
Echo ---------------------------

rem Th?c hi?n các phép toán
Call :ADDITION
Echo ---------------------------
Call :SUBTRACTION
Echo ---------------------------
Call :MULTIPLICATION
Echo ---------------------------
Call :DIVISION
Echo ---------------------------

rem Thoát ch??ng trình
EXIT /b

rem FUNCTIONS
rem Hàm tính ?? dài ph?n th?p phân
:COUNTDECIMAL
    if not defined num_temp exit /b
    Set /a count=0
    for /f "delims=." %%a in ("!num_temp!") do set decimal_part=%%b
    if defined decimal_part (
        set count_temp=!decimal_part!
        :count_loop
        if not "!count_temp:~-1!" == "" (
            set /a count+=1
            set count_temp=!count_temp:~0,-1!
            goto :count_loop
        )
    )
Exit /b

rem Hàm chu?n hóa hai s? th?p phân
:DECIMAL_STANDARDIZATION
    :LoopStandardization
    if !a! EQU !b! goto :EndStandardization
    if !a! LSS !b! (
        Set /a a+=1
        Set tmp_num1=!tmp_num1!0
    )
    if !b! LSS !a! (
        Set /a b+=1
        Set tmp_num2=!tmp_num2!0
    )
    goto :LoopStandardization
    :EndStandardization
Exit /b

:ADDITION
    Set /a result=!tmp_num1!+!tmp_num2!
    if !result! LSS 0 (
        Set result_str=!result:~1!
        Echo The addition of %num1% and %num2% is: -!!result_str:~0,-!max_decimal_places!!.!result_str:~-!max_decimal_places!!
    ) else (
        Echo The addition of %num1% and %num2% is: !result:~0,-!max_decimal_places!!.!result:~-!max_decimal_places!!
    )
Exit /b

:SUBTRACTION
    Set /a result=!tmp_num1!-!tmp_num2!
    if !result! LSS 0 (
        Set result_str=!result:~1!
        Echo The subtraction of %num1% and %num2% is: -!!result_str:~0,-!max_decimal_places!!.!result_str:~-!max_decimal_places!!
    ) else (
        Echo The subtraction of %num1% and %num2% is: !result:~0,-!max_decimal_places!!.!result:~-!max_decimal_places!!
    )
Exit /b

:MULTIPLICATION
    Set /a result=!tmp_num1!*!tmp_num2!
    Set /a decimal_places=!count1!+!count2!
    if !result! LSS 0 (
        Set result_str=!result:~1!
        Echo The multiplication of %num1% and %num2% is: -!!result_str:~0,-!decimal_places!!.!result_str:~-!decimal_places!!
    ) else (
        Echo The multiplication of %num1% and %num2! is: !result:~0,-!decimal_places!!.!result:~-!decimal_places!!
    )
Exit /b

:DIVISION
    Set /a scale=100
    Set /a dividend=!tmp_num1!*!scale!
    Set /a result=!dividend!/!tmp_num2!
    Set /a decimal_places=!count1!
    if !result! LSS 0 (
        Set result_str=!result:~1!
        Echo The division of %num1% by %num2! is: -!!result_str:~0,-!decimal_places!!.!result_str:~-!decimal_places!!
    ) else (
        Echo The division of %num1% by %num2! is: !result:~0,-!decimal_places!!.!result:~-!decimal_places!!
    )
Exit /b