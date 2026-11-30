@echo off
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 goto semnode
if not exist node_modules\node-red\red.js goto preparar
if not exist public\index.html goto preparar
if not exist runtime\flows.json goto preparar
echo Abra no navegador: http://127.0.0.1:1882/
echo Mantenha esta janela aberta. Para encerrar: Ctrl+C.
call npm start
if errorlevel 1 goto erro
exit /b 0
:semnode
echo Node.js nao encontrado. Solicite a preparacao do computador ao professor.
pause
exit /b 1
:preparar
echo Ambiente ainda nao preparado. Execute Preparar_Ambiente.cmd com o professor.
pause
exit /b 1
:erro
echo Confira se o receptor ja esta aberto em outra janela.
echo Se a porta 1882 estiver ocupada, use a instancia que ja esta funcionando.
pause
exit /b 1
