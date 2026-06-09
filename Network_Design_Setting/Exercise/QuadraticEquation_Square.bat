@Echo OFF
Echo Program to solve the quadratic equation: ax^2 + bx + c=0
Echo (Nghiem voi do chinh xac 6 chu so thap phan)

:NHAP_BIEN
set /p A=Nhap A (A != 0):
if "%A%"=="0" goto NHAP_BIEN
set /p B=Nhap B:
set /p C=Nhap C:

::=====DELTA========
set /a DELTA=B*B - 4*A*C
echo Delta=%DELTA%

if %DELTA% LSS 0 (
echo The equation has no solution.
GOTO KET_THUC
)
if %DELTA% EQU 0 (
set /a TU_SO=-1*B
set /a MAU_SO=2*A
GOTO NGHIEP_KEP
)
if %DELTA% GTR 0 (
set /a MAU_SO=2*A
GOTO CAN_BAC_HAI
)

::=====CAN Bac HAi========
:CAN_BAC_HAI
set /a HE_SO_NHAN=1000000 
set /a DELTA_NHAN_SCALE=%DELTA% * %HE_SO_NHAN%

if %DELTA_NHAN_SCALE% LSS %DELTA% (
Echo Loi:  tran so.
GOTO KET_THUC
)

set /a LOW=0
set /a CAN_DELTA_SCALED_3=0 

set /a HIGH_MAX=40000
set /a HIGH=%DELTA_NHAN_SCALE%/1000 
if %HIGH% LSS 1000 set /a HIGH=1000
if %HIGH% GTR %HIGH_MAX% set /a HIGH=%HIGH_MAX%

:TIM_KIEM_NHI_PHAN
if %LOW% GTR %HIGH% goto KET_THUC_TIM_KIEM
set /a MID=(%LOW% + %HIGH%) / 2
if %MID% EQU 0 set /a MID=1
set /a BINH_PHUONG=%MID% * %MID% 

if %BINH_PHUONG% EQU %DELTA_NHAN_SCALE% (
set /a CAN_DELTA_SCALED_3=%MID%
goto KET_THUC_TIM_KIEM
) else if %BINH_PHUONG% LSS %DELTA_NHAN_SCALE% (
set /a CAN_DELTA_SCALED_3=%MID%
set /a LOW=%MID% + 1
) else (
set /a HIGH=%MID% - 1
)

Goto TIM_KIEM_NHI_PHAN

:KET_THUC_TIM_KIEM

set /a APPROX_SQ=%CAN_DELTA_SCALED_3% * %CAN_DELTA_SCALED_3%
set /a SO_DU=%DELTA_NHAN_SCALE% - %APPROX_SQ%
set /a CAN_HIEN_TAI=%CAN_DELTA_SCALED_3%
set "CHU_SO_SAU="
set /a SO_CHU_SO_CON_LAI=3

:VONG_LAP_TINH_TAY
if %SO_CHU_SO_CON_LAI% EQU 0 goto KET_THUC_TINH_TAY

set /a SO_DU_MOI=%SO_DU% * 100
set /a UOC_SO_BASE=2 * %CAN_HIEN_TAI% * 10

set /a CHU_SO_TIEP_THEO=9
:TIM_CHU_SO_TIEP_THEO
if %CHU_SO_TIEP_THEO% LSS 0 set /a CHU_SO_TIEP_THEO=0 & goto KET_THUC_TIM_CHU_SO

set /a TEST_UOC_SO=%UOC_SO_BASE% + %CHU_SO_TIEP_THEO%
set /a TEST_VALUE=%TEST_UOC_SO% * %CHU_SO_TIEP_THEO%

if %TEST_VALUE% LSS 0 (
set /a CHU_SO_TIEP_THEO=0
goto KET_THUC_TIM_CHU_SO
)

if %TEST_VALUE% LEQ %SO_DU_MOI% (
goto KET_THUC_TIM_CHU_SO
)
set /a CHU_SO_TIEP_THEO=%CHU_SO_TIEP_THEO% - 1
goto TIM_CHU_SO_TIEP_THEO
:KET_THUC_TIM_CHU_SO

set "CHU_SO_SAU=%CHU_SO_SAU%%CHU_SO_TIEP_THEO%"

set /a SO_TRU=%TEST_UOC_SO% * %CHU_SO_TIEP_THEO%
set /a SO_DU=%SO_DU_MOI% - %SO_TRU%

set /a CAN_HIEN_TAI=%CAN_HIEN_TAI% * 10 + %CHU_SO_TIEP_THEO%

set /a SO_CHU_SO_CON_LAI=%SO_CHU_SO_CON_LAI% - 1
Goto VONG_LAP_TINH_TAY

:KET_THUC_TINH_TAY
set /a CAN_DELTA_SCALED=%CAN_HIEN_TAI% 

GOTO NGHIEP_THU_NHAT


:NGHIEP_KEP
set /a TU_SO_SCALED=%TU_SO%*1000000
set /a MAU_SO_SCALED=%MAU_SO%

set "DAU_X="
set /a ABS_TU_SO=%TU_SO_SCALED%
if %TU_SO_SCALED% LSS 0 (
set "DAU_X=-"
set /a ABS_TU_SO=%TU_SO_SCALED% * -1
)
set /a X_SCALED_ABS=%ABS_TU_SO% / %MAU_SO_SCALED%
set X=%DAU_X%%X_SCALED_ABS%
GOTO DINH_DANG_X

:NGHIEP_THU_NHAT
set /a TU_SO1_SCALED = -1*B*1000000 + %CAN_DELTA_SCALED%
set /a MAU_SO_SCALED = %MAU_SO% 

set "DAU_X1="
set /a ABS_TU_SO1=%TU_SO1_SCALED%
if %TU_SO1_SCALED% LSS 0 (
set "DAU_X1=-"
set /a ABS_TU_SO1=%TU_SO1_SCALED% * -1
)
set /a X1_SCALED_ABS = %ABS_TU_SO1% / %MAU_SO_SCALED%
set X1=%DAU_X1%%X1_SCALED_ABS%
GOTO NGHIEP_THU_HAI

:NGHIEP_THU_HAI
set /a TU_SO2_SCALED = -1*B*1000000 - %CAN_DELTA_SCALED%
set "DAU_X2="
set /a ABS_TU_SO2=%TU_SO2_SCALED%
if %TU_SO2_SCALED% LSS 0 (
set "DAU_X2=-"
set /a ABS_TU_SO2=%TU_SO2_SCALED% * -1
)
set /a X2_SCALED_ABS = %ABS_TU_SO2% / %MAU_SO_SCALED%
set X2=%DAU_X2%%X2_SCALED_ABS%
GOTO DINH_DANG_X1X2



::=====??NH D?NG =======

:DINH_DANG_X
set "DAU_X="
set "CHUOI_X=%X%"
if "%CHUOI_X:~0,1%"=="-" (
set "DAU_X=-"
set "CHUOI_X=%CHUOI_X:~1%"
)

if not defined CHUOI_X set "CHUOI_X=0"
set "CHUOI_X=000000%CHUOI_X%"

set "PHAN_NGUYEN=%CHUOI_X:~0,-6%"
set "PHAN_THAP_PHAN=%CHUOI_X:~-6%"

if "%PHAN_NGUYEN%"=="" set "PHAN_NGUYEN=0"
    
if "%PHAN_NGUYEN:~0,1%"=="0" (
for /f "tokens=* delims=0" %%i in ("%PHAN_NGUYEN%") do (
set "PHAN_NGUYEN=%%i"
)
if not defined PHAN_NGUYEN set "PHAN_NGUYEN=0"
)
echo Result: x1=x2=%DAU_X%%PHAN_NGUYEN%.%PHAN_THAP_PHAN%
GOTO KET_THUC


::=====??NH D?NG CHU?I=======

:DINH_DANG_X1X2
set "DAU_X1="
set "CHUOI_X1=%X1%"
if "%CHUOI_X1:~0,1%"=="-" (
set "DAU_X1=-"
set "CHUOI_X1=%CHUOI_X1:~1%"
)
if not defined CHUOI_X1 set "CHUOI_X1=0"
set "CHUOI_X1=000000%CHUOI_X1%"
set "PHAN_NGUYEN1=%CHUOI_X1:~0,-6%"
set "PHAN_THAP_PHAN1=%CHUOI_X1:~-6%"
if "%PHAN_NGUYEN1%"=="" set "PHAN_NGUYEN1=0"

if "%PHAN_NGUYEN1:~0,1%"=="0" (
for /f "tokens=* delims=0" %%i in ("%PHAN_NGUYEN1%") do (
set "PHAN_NGUYEN1=%%i"
)
if not defined PHAN_NGUYEN1 set "PHAN_NGUYEN1=0"
)

set "DAU_X2="
set "CHUOI_X2=%X2%"
if "%CHUOI_X2:~0,1%"=="-" (
set "DAU_X2=-"
set "CHUOI_X2=%CHUOI_X2:~1%"
)
if not defined CHUOI_X2 set "CHUOI_X2=0"
set "CHUOI_X2=000000%CHUOI_X2%"
set "PHAN_NGUYEN2=%CHUOI_X2:~0,-6%"
set "PHAN_THAP_PHAN2=%CHUOI_X2:~-6%"
if "%PHAN_NGUYEN2%"=="" set "PHAN_NGUYEN2=0"
    
if "%PHAN_NGUYEN2:~0,1%"=="0" (
for /f "tokens=* delims=0" %%i in ("%PHAN_NGUYEN2%") do (
set "PHAN_NGUYEN2=%%i"
)
if not defined PHAN_NGUYEN2 set "PHAN_NGUYEN2=0"
)
 
echo Result: x1=%DAU_X1%%PHAN_NGUYEN1%.%PHAN_THAP_PHAN1%
echo Result: x2=%DAU_X2%%PHAN_NGUYEN2%.%PHAN_THAP_PHAN2%
GOTO KET_THUC

:KET_THUC
pause