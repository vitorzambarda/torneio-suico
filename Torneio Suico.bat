@echo off
rem ============================================================
rem  TORNEIO SUICO - Inicializador em modo aplicativo
rem  Abre o sistema em janela propria, sem barras de navegador.
rem  Mantenha este arquivo na MESMA PASTA do torneio_suico.html
rem ============================================================
setlocal
set "HTML=%~dp0torneio_suico.html"

if not exist "%HTML%" (
  echo Arquivo torneio_suico.html nao encontrado nesta pasta.
  echo Coloque este inicializador na mesma pasta do sistema.
  pause
  exit /b
)

rem --- Microsoft Edge (vem instalado em todo Windows 10/11) ---
set "EDGE=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if exist "%EDGE%" ( start "" "%EDGE%" --app="file:///%HTML%" & exit /b )
set "EDGE=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
if exist "%EDGE%" ( start "" "%EDGE%" --app="file:///%HTML%" & exit /b )

rem --- Google Chrome ---
set "CHROME=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if exist "%CHROME%" ( start "" "%CHROME%" --app="file:///%HTML%" & exit /b )
set "CHROME=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if exist "%CHROME%" ( start "" "%CHROME%" --app="file:///%HTML%" & exit /b )
set "CHROME=%LocalAppData%\Google\Chrome\Application\chrome.exe"
if exist "%CHROME%" ( start "" "%CHROME%" --app="file:///%HTML%" & exit /b )

rem --- Ultimo recurso: navegador padrao (com barras) ---
start "" "%HTML%"
exit /b
