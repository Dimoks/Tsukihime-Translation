@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

set "RAW_DIR=..\allpac_raw"
set "THUMB_DIR=thumb"

if not exist "%RAW_DIR%\" (
	echo Error: directory not found: %RAW_DIR%
	pause
	exit /b 1
)
if not exist "%THUMB_DIR%\" (
	echo Error: directory not found: %THUMB_DIR%
	pause
	exit /b 1
)

set /a count=0

for %%F in ("%RAW_DIR%\*.jpg" "%RAW_DIR%\*.JPG" "%RAW_DIR%\*.jpeg" "%RAW_DIR%\*.JPEG") do (
	call :toLower "%%~nF" lowername
	if errorlevel 1 (
		echo Error when calling the toLower function for %%F.
		pause
		exit /b 1
	)

	if exist "%THUMB_DIR%\%%~nF.png" (
		echo Deletion: %THUMB_DIR%\%%~nF.png ^(thumb for %%~nxF from allpac_raw^)
		del /f /q "%THUMB_DIR%\%%~nF.png"
		set /a count+=1
	) else if exist "%THUMB_DIR%\!lowername!.png" (
		echo Удаление: %THUMB_DIR%\!lowername!.png ^(thumb for %%~nxF from allpac_raw^)
		del /f /q "%THUMB_DIR%\!lowername!.png"
		set /a count+=1
	)
)

echo Done. Files deleted: !count!.
pause
goto :eof

:: A function to convert a string to lowercase and store it in another variable
:toLower
setlocal
:: strIn [in]  - the value of the string to be converted
:: strOut [out] - a reference to a string variable in which the result will be stored
if "%~1"=="" (
	echo Error: No input string provided.
	exit /b 1
)

set "result=%~1"  :: Get the value of the original string
if not defined result (
	echo Error: Input string is undefined.
	exit /b 1
)

:: Iterating through all uppercase characters and converting them to lowercase
for %%a in (
	"A=a" "B=b" "C=c" "D=d" "E=e" "F=f" "G=g" "H=h" "I=i"
	"J=j" "K=k" "L=l" "M=m" "N=n" "O=o" "P=p" "Q=q" "R=r"
	"S=s" "T=t" "U=u" "V=v" "W=w" "X=x" "Y=y" "Z=z"
	"А=а" "Б=б" "В=в" "Г=г" "Д=д" "Е=е" "Ё=ё" "Ж=ж" "З=з"
	"И=и" "Й=й" "К=к" "Л=л" "М=м" "Н=н" "О=о" "П=п" "Р=р"
	"С=с" "Т=т" "У=у" "Ф=ф" "Х=х" "Ц=ц" "Ч=ч" "Ш=ш" "Щ=щ"
	"Ъ=ъ" "Ы=ы" "Ь=ь" "Э=э" "Ю=ю" "Я=я"
) do (
	set "result=!result:%%~a!"
)

:: Save the result to an output variable
endlocal & set "%~2=%result%"
exit /b 0