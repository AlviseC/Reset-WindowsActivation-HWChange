@echo off
:: =================================================================
:: WINDOWS LICENSE RESET TOOL - ANGOLO DI WINDOWS
:: Reset dello stato della licenza e inserimento nuova Key
:: =================================================================

:: --- INIZIO BLOCCO AUTO-ELEVAZIONE ---
>nul 2>&1 "%SYSTEMROOT%\system32\cacls.exe" "%SYSTEMROOT%\system32\config\system"
if '%errorlevel%' NEQ '0' (
    echo Richiesta privilegi di amministratore in corso...
    goto uacPrompt
) else ( goto gotAdmin )

:uacPrompt
    echo Set UAC = CreateObject^("Shell.Application"^) > "%temp%\getadmin.vbs"
    echo UAC.ShellExecute "%~s0", "", "", "runas", 1 >> "%temp%\getadmin.vbs"
    "%temp%\getadmin.vbs"
    exit /B

:gotAdmin
    if exist "%temp%\getadmin.vbs" ( del "%temp%\getadmin.vbs" )
    pushd "%cd%"
    CD /D "%~dp0"
:: --- FINE BLOCCO AUTO-ELEVAZIONE ---

title Activation Tool - Angolo di Windows
color 0f

echo ===================================================
echo   RESET LICENZA WINDOWS
echo ===================================================
echo.
echo Questo script rimuovera le chiavi correnti dal registro
echo e ripristinera i file di licenza (tokens.dat).
echo.
echo ATTENZIONE: Assicurati di avere una Product Key valida.
echo.
pause

:: --- 1. PULIZIA CHIAVI REGISTRO ---
echo [1/4] Pulizia chiavi dal registro di sistema...
slmgr /cpky
slmgr /ckms

:: --- 2. RESET SERVIZIO PROTEZIONE SOFTWARE ---
echo [2/4] Reset del servizio Software Protection...
net stop sppsvc /y
if exist "%windir%\System32\spp\store\2.0\tokens.dat" (
    ren "%windir%\System32\spp\store\2.0\tokens.dat" tokens.old
    echo Cartella tokens rinominata correttamente.
)
slmgr /rilc

:: --- 3. RICHIESTA PRODUCT KEY ---
echo.
echo ===================================================
echo   INSERIMENTO NUOVA PRODUCT KEY
echo ===================================================
echo Inserisci la tua Product Key nel formato:
echo XXXXX-XXXXX-XXXXX-XXXXX-XXXXX
echo.
set /p "mykey=Digita qui la Product Key e premi INVIO: "

if "%mykey%"=="" (
    echo.
    echo ERRORE: Non hai inserito nessuna chiave.
    echo Lo script verra terminato senza cambiare la licenza.
    pause
    exit
)

:: --- 4. ATTIVAZIONE ---
echo.
echo [4/4] Applicazione della chiave: %mykey%...
changepk.exe /productkey %mykey%

echo.
echo Operazione completata. 
echo Verifica lo stato dell'attivazione nelle Impostazioni di Windows.
echo.
pause
exit