@echo off
cd /d "%~dp0"
echo Preparacao inicial do computador pelo professor ou tecnico.
where node >nul 2>nul
if errorlevel 1 goto erro
call npm ci --no-audit --no-fund
if errorlevel 1 goto erro
if not exist public\index.html (
  call npm run build
  if errorlevel 1 goto erro
)
echo Preparacao concluida. Use Iniciar_Receptor.cmd.
pause
exit /b 0
:erro
echo Falha na preparacao. Confira Node.js, conexao com a Internet e mensagens acima.
pause
exit /b 1
