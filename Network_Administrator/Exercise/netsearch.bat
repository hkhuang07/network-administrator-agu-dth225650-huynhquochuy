@Echo OFF
Setlocal
Set /p mang=Nhap so thu tu mang can tim:
@Echo NEU DUA VAO SO BIT CUA HOSTID THI CHON 1, NEU DUA VAO SO MAY THI CHON 2
Set /p kt=Ban lua chon 1 hoac 2:
If %kt%==1 (Set /p HostID=Nhap so bit cua HostID: ) ELSE Call :NHAPLIEU
If "%mang%"=="/?" Goto HELP
Set /a mang=%mang%-1
:: Xac dinh classbit va so bit thuoc classbit
If %HostID% LEQ 8 ( Set ClassBit=110
					Set /a cBit=3   ) ELSE (If %HostID% LEQ 16 (Set ClassBit=10
																Set /a cBit=2   ) ELSE (Set ClassBit=0
																						Set /a cBit=1  ))
Set /a NetID=32-%HostID%-%cBit%
Set /a sm=%NetID%+%cBit%
Set /a i=0
Set Host2=
::Chuyen ve nhi phan phan HostID
:HOSTTO2
	If %i%==%HostID% Goto ENDHOST2
	Set Host2=%Host2%0
	Set /a i=%i%+1
	Goto HOSTTO2
:ENDHOST2
::Chuyenr ve nhi phan phan NetID
Set mang2=
Set /a i=0
:NETTO2
	If %mang%==0 Goto ENDNET2
	Set /a SoDu= %mang% %% 2
	Set /a mang=%mang%/2
	Set mang2=%SoDu%%mang2%
	Set /a i=%i%+1
	Goto NETTO2
:ENDNET2
::Bo sung bit 0 phan NetID
Set mangfull=%mang2%
:NETFULL
	If %i%==%NetID% Goto ENDNETFULL
	Set mangfull=0%mangfull%
	Set /a i=%i%+1
	Goto NETFULL
:ENDNETFULL
Set tongmang=%ClassBit%%mangfull%%Host2%
::Chuyen tung phan W, X, Y, Z ve thap phan
Set So=%tongmang:~0,8%
Call :CONVERT10
Set /a W=%str%
Set So=%tongmang:~8,8%
Call :CONVERT10
Set /a X=%str%
Set So=%tongmang:~16,8%
Call :CONVERT10
Set /a Y=%str%
Set So=%tongmang:~24,8%
Call :CONVERT10
Set /a Z=%str%
@Echo ========== KET QUA ==========
@Echo Mang can tim la: %W%.%X%.%Y%.%Z%/%sm%
Endlocal
Exit /b

::CHUONG TRINH CON - CHUYEN NHI PHAN VE THAP PHAN
:CONVERT10
  Set /a i=0
  Set str=
	:LOOP
	  If "%So%" EQU "" Goto END10
	  Set temp=%So:~-1%
	  Set /a mu=%i%
	  Set /a Number=1
		:HAMMU
	 	  If %mu% EQU 0 Goto ENDHAMMU
		  Set /a Number=%Number%*2
		  Set /a mu=%mu%-1
		  Goto HAMMU
		:ENDHAMMU
	  Set So=%So:~0,-1%
	  Set /a i=%i%+1
	  Set str=%str%+%temp%*%Number%
	  Goto LOOP
:END10
Exit /b
:NHAPLIEU
Set /p somay=Nhap so may can trien khai: 
Set /a somay=%somay%+2
Set /a i=1
Set /a HostID=0
:LAP
  If %i% GEQ %somay% Goto ENDLAP
  Set /a i=%i%*2
  Set /a HostID=%HostID%+1
  Goto LAP
:ENDLAP	
:ENDNHAPLIEU
Exit /b
:HELP
@Echo CHUONG TRINH TIM DIA CHI MANG
@Echo RUN: NetSearch mang_can_tim [so_bit_HostID | So may]
@Echo Vi du: NetSearch 200 8 (Tim mang thu 200 voi HostID=8 bit)