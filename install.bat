@echo off
echo === Instalacao Manual Robot Framework ===
echo.

echo Verificando Python...
py --version
if errorlevel 1 (
    echo ERRO: Python nao encontrado!
    echo Instale Python de: https://www.python.org/downloads/
    pause
    exit /b 1
)

echo.
echo Instalando dependencias...
py -m pip install robotframework==6.1.1
py -m pip install robotframework-seleniumlibrary==6.2.0
py -m pip install webdriver-manager==4.0.1

echo.
echo Verificando instalacao...
py -m robot --version
if errorlevel 1 (
    echo Tentando comando robot diretamente...
    robot --version
)

echo.
echo === Instalacao concluida! ===
echo.
echo Para executar os testes:
echo   robot tests/
echo   ou
echo   py -m robot tests/
echo.
pause