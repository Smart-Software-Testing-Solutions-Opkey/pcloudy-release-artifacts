@echo off
REM pcloudy-proxy-tunnel-windows.cmd -- architecture-detecting launcher.
REM
REM NOTE THE NAME: this is the MULTI-DOMAIN test build, deliberately
REM named differently from the plain "tunnel-client-windows" prod
REM utility so the two are never accidentally mixed up on a machine
REM that has both. If you're testing multi-domain/SNI features, use
REM this one; for ordinary production tunnels, use the prod utility
REM instead.
REM
REM There is no single-file "universal" binary format on Windows the
REM way macOS has for Mach-O -- a PE executable can only ever target
REM ONE architecture. This script is the closest practical equivalent:
REM run this one command regardless of your machine's architecture,
REM and it launches the correct real .exe underneath.
REM
REM Requires pcloudy-proxy-tunnel-windows-amd64.exe and
REM pcloudy-proxy-tunnel-windows-arm64.exe to be present in the
REM SAME folder as this script -- all three ship together, this is
REM just a dispatcher, not a replacement for either.

setlocal
set ARCH=%PROCESSOR_ARCHITECTURE%
if defined PROCESSOR_ARCHITEW6432 set ARCH=%PROCESSOR_ARCHITEW6432%

if /I "%ARCH%"=="AMD64" (
  "%~dp0pcloudy-proxy-tunnel-windows-amd64.exe" %*
  exit /b %ERRORLEVEL%
)
if /I "%ARCH%"=="ARM64" (
  "%~dp0pcloudy-proxy-tunnel-windows-arm64.exe" %*
  exit /b %ERRORLEVEL%
)

echo pcloudy-proxy-tunnel-windows: unsupported architecture: %ARCH% 1>&2
echo pcloudy-proxy-tunnel-windows: only AMD64 and ARM64 are provided 1>&2
exit /b 1
