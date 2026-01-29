@echo off
echo ====================================
echo   Fox Taming Mod - Compilador
echo ====================================
echo.

REM Verificar se Java está instalado
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERRO] Java nao encontrado!
    echo Por favor, instale Java 21 em: https://adoptium.net/
    pause
    exit /b 1
)

echo [OK] Java encontrado!
echo.

REM Limpar builds anteriores
echo [1/3] Limpando builds anteriores...
call gradlew.bat clean
echo.

REM Compilar o mod
echo [2/3] Compilando o mod...
call gradlew.bat build
echo.

REM Verificar se compilou com sucesso
if %errorlevel% equ 0 (
    echo ====================================
    echo   COMPILACAO BEM-SUCEDIDA!
    echo ====================================
    echo.
    echo O arquivo .jar esta em:
    echo build\libs\fox-taming-mod-1.0.0.jar
    echo.
    echo [3/3] Abrindo pasta do mod compilado...
    start build\libs
) else (
    echo ====================================
    echo   ERRO NA COMPILACAO!
    echo ====================================
    echo.
    echo Verifique os erros acima.
)

echo.
pause
