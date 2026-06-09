@Echo OFF
rem Declare variable
set /p a=Enter a number you need to find square root: 
set /a a=%a%
Set /a b=0
set /a count=0
:INTEGER
   set /a count=%count%+1
   set /a c=%b%*%b%
	IF %c% GEQ %a% Goto ENDINTEGER
	set /a b=%b%+1
	Goto INTEGER
:ENDINTEGER

Set /a b=%b%-1
Set /a b=%b%*100
Set /a a=%a%*10000

:DECIMAL
   set /a count=%count%+1
   set /a c=%b%*%b%
	IF %c% GEQ %a% Goto ENDDECIMAL
	set /a b=%b%+1
	Goto DECIMAL
:ENDDECIMAL
set /a b=%b%-1
echo The number of loop is %count% th
echo Result %b:~0,-2%,%b:~1,2%