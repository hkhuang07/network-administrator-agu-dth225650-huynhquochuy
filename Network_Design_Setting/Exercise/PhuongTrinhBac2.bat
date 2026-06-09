@echo off
echo Chuong trinh giai Phuong trinh bac 2: ax^2 + bx + c=0

:NhapA
set /p a=Nhap a (a khac 0):
if %a%==0 goto NhapA
set /p b=Nhap b:
set /p c=Nhap c:

::Tinh Delta
set /a Delta=b*b - 4*a*c
echo Delta=%Delta%

if %Delta% LSS 0 (
echo Phuong trinh vo nghiem. 
GOTO end
)

if %Delta% EQU 0 (
echo Phuong trinh co nghiem kep.
set /a tuso=-1*b
set /a mauso= 2*a
GOTO TimNghiemKep
)

if %Delta% GTR 0 (
echo Phuong trinh co 2 nghiem phan biet.
set /a mauso=2*a
set /a sqrtDelta=Delta
GOTO TinhCanDelta
)

:TimNghiemKep
set /a du= %tuso% %% %mauso%
if %du% EQU  0 (
set /a x=%tuso%/%mauso%
GOTO KetQua
)
if  %du% NEQ 0 (
set /a in=%tuso%/%mauso%
GOTO ChiaThapPhan
)

:TimNghiem1
set /a tuso1= -1*b+sqrtDelta
set /a du= %tuso1% %% %mauso%
if %du% EQU  0 (
set /a x1=tuso1/mauso
GOTO TimNghiem2
)
if %du% NEQ 0 (
set /a in=%tuso1%/%mauso%
GOTO ChiaThapPhan1
)


:TimNghiem2
set /a tuso2=-1*b-sqrtDelta
set /a du= %tuso2% %% %mauso%
if %du% EQU  0 (
set /a x2=tuso2/mauso
GOTO KetQua
)
if  %du% NEQ 0 (
set /a in=%tuso2%/%mauso%
GOTO ChiaThapPhan2
)
:ChiaThapPhan
set /a tmp= %du% *10
if %tmp% LSS 0 (
	set /a tmp=%du% *10*-1
)
set /a r=tmp/mauso
set /a du2= %tmp% %% %mauso%
set /a tmp=r*10
	if %du2% EQU 0 (
	set x2=%in%.%r%%r2%
	GOTO KetQua
	)
	if %du2% NEQ (
	set /a r2=du2/mauso
	set x2=%in%.%r%%r2%
	GOTO KetQua
	)
:ChiaThapPhan1
set /a tmp= %du% *10
if %tmp% LSS 0 (
	set /a tmp=%du% *10*-1
)
set /a r=tmp/mauso
set /a du2= %tmp% %% %mauso%
set /a tmp=r*10
	if %du2% EQU 0 (
	set x1=%in%.%r%
	GOTO TimNghiem2
	)
	if %du2% NEQ (
	set /a r2=du2/mauso
	set x1=%in.%r%%r2%
	GOTO TimNghiem2
	)
GOTO TimNghiem2
)
:ChiaThapPhan2
set /a tmp= %du% *10
if %tmp% LSS 0 (
	set /a tmp=%du% *10*-1
)
set /a r=tmp/mauso
set /a du2= %tmp% %% %mauso%
set /a tmp=r*10
	if %du2% EQU 0 (
	set x2=%in%.%r%
	GOTO KetQua
	)
	if %du2% NEQ (
	set /a r2=du2/mauso
	set x2=%in%.%r%%r2%
	GOTO KetQua
	)
	
	
:TinhCanDelta

set /a guess=%sqrtDelta% / 2
set /a prev_guess=0
:loop
set /a temp=guess + sqrtDelta / guess
set /a guess=temp / 2
if %guess%==%prev_guess% goto endLoop
set /a prev_guess=%guess%
GOTO loop
:endLoop
set sqrtDelta=%guess%
GOTO TimNghiem1

:KetQua
if %Delta% EQU 0 (
echo Ket qua la:
echo x1=x2=%x%
)
if %Delta% GTR 0 (
echo Ket qua la:
echo x1=%x1%
echo x2=%x2%
)
:end
pause