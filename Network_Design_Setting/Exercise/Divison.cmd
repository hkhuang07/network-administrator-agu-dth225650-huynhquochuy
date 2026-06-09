@Echo off
set dividend=%1
set divisor=%2
set odd=%3
set /a quotient=%dividend%/%divisor%
set /a remainder=%dividend% %% %divisor%
set str= %quotient%,
:LOOP
	If %odd% EQU 0 Goto DISPLAY
	set /a remainder=%remainder%*10
	set /a quotient=%remainder% / %divisor%
	set str=%str%%quotient%
	set /a remainder=%remainder% %% %divisor%
	set /a odd=%odd%-1
	Goto LOOP
:DISPLAY
Echo ===Result: %str%===
pause
