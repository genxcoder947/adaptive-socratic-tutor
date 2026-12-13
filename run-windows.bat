@echo off
setlocal
cd /d "%~dp0"
rem Add the locally installed language tools that their installers did not put on PATH.
if not defined JAVA_HOME (
  for /d %%J in ("%ProgramFiles%\Eclipse Adoptium\jdk*-hotspot") do if exist "%%~fJ\bin\javac.exe" set "JAVA_HOME=%%~fJ"
)
if defined JAVA_HOME set "PATH=%JAVA_HOME%\bin;%PATH%"
for /d %%R in ("%LOCALAPPDATA%\Programs\R\R-*") do if exist "%%~fR\bin\x64\Rscript.exe" set "PATH=%%~fR\bin\x64;%PATH%"
for /d %%J in ("%LOCALAPPDATA%\Programs\Julia-*") do if exist "%%~fJ\bin\julia.exe" set "PATH=%%~fJ\bin;%PATH%"
if exist "%LOCALAPPDATA%\Programs\Git\bin\bash.exe" set "PATH=%LOCALAPPDATA%\Programs\Git\bin;%PATH%"
if exist "%ProgramFiles%\Elixir\bin\elixir.bat" set "PATH=%ProgramFiles%\Elixir\bin;%PATH%"
if exist "%ProgramFiles%\Erlang OTP\bin\erl.exe" set "PATH=%ProgramFiles%\Erlang OTP\bin;%PATH%"
if exist "%SystemDrive%\msys64\ucrt64\bin\gfortran.exe" set "PATH=%SystemDrive%\msys64\ucrt64\bin;%PATH%"
if exist "%ProgramFiles%\scala-cli-x86_64-pc-win32\scala-cli.exe" set "PATH=%ProgramFiles%\scala-cli-x86_64-pc-win32;%PATH%"
if exist "%SystemDrive%\FPC\3.2.2\bin\i386-win32\fpc.exe" set "PATH=%SystemDrive%\FPC\3.2.2\bin\i386-win32;%PATH%"
if exist "%SystemDrive%\D\dmd2\windows\bin64\dmd.exe" set "PATH=%SystemDrive%\D\dmd2\windows\bin64;%PATH%"
if exist "%LOCALAPPDATA%\Programs\Crystal\crystal.exe" set "PATH=%LOCALAPPDATA%\Programs\Crystal;%PATH%"
if exist "%LOCALAPPDATA%\Microsoft\WinGet\Links" set "PATH=%LOCALAPPDATA%\Microsoft\WinGet\Links;%PATH%"
if exist "%SystemDrive%\ghcup\bin\ghc.exe" (
  set "GHCUP_MSYS2=%SystemDrive%\msys64"
  set "PATH=%SystemDrive%\ghcup\bin;%PATH%"
)
for /d %%K in ("%LOCALAPPDATA%\Programs\kotlin-compiler-*") do if exist "%%~fK\kotlinc\bin\kotlinc.bat" set "PATH=%%~fK\kotlinc\bin;%PATH%"
for /d %%V in ("%LOCALAPPDATA%\Programs\vlang-*") do if exist "%%~fV\v\v.exe" set "PATH=%%~fV\v;%PATH%"
if exist "%APPDATA%\npm\tsc.cmd" set "PATH=%APPDATA%\npm;%PATH%"
set "OPAMROOT=%LOCALAPPDATA%\opam"
for /d %%O in ("%LOCALAPPDATA%\Microsoft\WinGet\Packages\OCaml.opam_*") do if exist "%%~fO\opam.exe" set "PATH=%%~fO;%PATH%"
for /f "tokens=*" %%O in ('opam env --shell=cmd --switch=default 2^>nul') do %%O
python --version >nul 2>&1
if errorlevel 1 (
  echo Python was not found.
  echo Install Python from https://www.python.org/downloads/windows/
  echo Check "Add python.exe to PATH", then reopen this file.
  pause
  exit /b 1
)
if not exist ".venv\Scripts\python.exe" (
  echo Creating virtual environment...
  python -m venv .venv
  if errorlevel 1 goto failed
)
echo Installing/checking Flask...
".venv\Scripts\python.exe" -m pip install -r requirements.txt
if errorlevel 1 goto failed
echo Starting Mentor. If port 8086 is busy, Mentor will select a free port and open that address.
".venv\Scripts\python.exe" app.py
goto done
:failed
echo Setup failed. See README.md and the error above.
pause
:done
endlocal
