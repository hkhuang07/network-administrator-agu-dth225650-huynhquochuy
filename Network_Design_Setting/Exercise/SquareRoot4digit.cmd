rem @Echo off
set /p num= Enter the number you want to squareroot:
set /a num1=%num%*1000000
set /a i=0
set /a tmp=%i%*%i%
:CHECK
	If %tmp% GEQ %num1% Goto ENCHECK
	Set /a i=%i%+1
	Set/a tmp=%i%*%i%
	Goto CHECK
:ENCHECK

Set /a i=%i%-1
Set str=%i:~0,-3%,%i:~-3%
Echo %str%