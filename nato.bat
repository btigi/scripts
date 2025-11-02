@echo off
setlocal enabledelayedexpansion

set "input=%*"
if "!input!"=="" (
    echo Usage: nato.bat [words or text]
    echo Converts text to NATO phonetic alphabet
    echo.
    echo Example: nato.bat hello world
    exit /b 0
)

:: Process each word from command line arguments
:processNextWord
if "%~1"=="" goto :eof

set "word=%~1"
call :processWord "!word!"

shift
goto :processNextWord

:processWord
setlocal enabledelayedexpansion
set "word=%~1"
set "result="
set "remaining=!word!"

:nextChar
if "!remaining!"=="" (
    echo !result!
    endlocal
    goto :eof
)
set "char=!remaining:~0,1!"
set "remaining=!remaining:~1!"
call :toLower "!char!" charLower
call :lookupNato "!charLower!" natoWord
if "!result!"=="" (
    set "result=!natoWord!"
) else (
    set "result=!result! !natoWord!"
)
goto :nextChar

:toLower
setlocal enabledelayedexpansion
set "char=%~1"
set "charLower=!char!"
set "charLower=!charLower:A=a!"
set "charLower=!charLower:B=b!"
set "charLower=!charLower:C=c!"
set "charLower=!charLower:D=d!"
set "charLower=!charLower:E=e!"
set "charLower=!charLower:F=f!"
set "charLower=!charLower:G=g!"
set "charLower=!charLower:H=h!"
set "charLower=!charLower:I=i!"
set "charLower=!charLower:J=j!"
set "charLower=!charLower:K=k!"
set "charLower=!charLower:L=l!"
set "charLower=!charLower:M=m!"
set "charLower=!charLower:N=n!"
set "charLower=!charLower:O=o!"
set "charLower=!charLower:P=p!"
set "charLower=!charLower:Q=q!"
set "charLower=!charLower:R=r!"
set "charLower=!charLower:S=s!"
set "charLower=!charLower:T=t!"
set "charLower=!charLower:U=u!"
set "charLower=!charLower:V=v!"
set "charLower=!charLower:W=w!"
set "charLower=!charLower:X=x!"
set "charLower=!charLower:Y=y!"
set "charLower=!charLower:Z=z!"
for /f "delims=" %%v in ("!charLower!") do endlocal & set "%~2=%%~v"
goto :eof

:lookupNato
setlocal enabledelayedexpansion
set "char=%~1"
set "natoWord=!char!"
if "!char!"=="a" set "natoWord=Alfa"
if "!char!"=="b" set "natoWord=Bravo"
if "!char!"=="c" set "natoWord=Charlie"
if "!char!"=="d" set "natoWord=Delta"
if "!char!"=="e" set "natoWord=Echo"
if "!char!"=="f" set "natoWord=Foxtrot"
if "!char!"=="g" set "natoWord=Golf"
if "!char!"=="h" set "natoWord=Hotel"
if "!char!"=="i" set "natoWord=India"
if "!char!"=="j" set "natoWord=Juliett"
if "!char!"=="k" set "natoWord=Kilo"
if "!char!"=="l" set "natoWord=Lima"
if "!char!"=="m" set "natoWord=Mike"
if "!char!"=="n" set "natoWord=November"
if "!char!"=="o" set "natoWord=Oscar"
if "!char!"=="p" set "natoWord=Papa"
if "!char!"=="q" set "natoWord=Quebec"
if "!char!"=="r" set "natoWord=Romeo"
if "!char!"=="s" set "natoWord=Sierra"
if "!char!"=="t" set "natoWord=Tango"
if "!char!"=="u" set "natoWord=Uniform"
if "!char!"=="v" set "natoWord=Victor"
if "!char!"=="w" set "natoWord=Whiskey"
if "!char!"=="x" set "natoWord=X-ray"
if "!char!"=="y" set "natoWord=Yankee"
if "!char!"=="z" set "natoWord=Zulu"
if "!char!"=="1" set "natoWord=One"
if "!char!"=="2" set "natoWord=Two"
if "!char!"=="3" set "natoWord=Three"
if "!char!"=="4" set "natoWord=Four"
if "!char!"=="5" set "natoWord=Five"
if "!char!"=="6" set "natoWord=Six"
if "!char!"=="7" set "natoWord=Seven"
if "!char!"=="8" set "natoWord=Eight"
if "!char!"=="9" set "natoWord=Nine"
if "!char!"=="0" set "natoWord=Zero"
for /f "delims=" %%v in ("!natoWord!") do endlocal & set "%~2=%%~v"
goto :eof
