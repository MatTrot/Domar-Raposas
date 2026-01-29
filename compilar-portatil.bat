@echo off
setlocal enabledelayedexpansion

echo ============================================
echo   FOX TAMING MOD - Compilador Portatil
echo   (NAO instala nada no seu PC)
echo ============================================
echo.

REM Verificar Java
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERRO] Java nao encontrado!
    echo.
    echo Voce precisa ter Java 21 instalado.
    echo Baixe em: https://adoptium.net/
    echo.
    echo Isso e NECESSARIO para compilar mods do Minecraft.
    pause
    exit /b 1
)

echo [OK] Java encontrado!
echo.

REM Criar pasta temporaria
set TEMP_DIR=%cd%\.gradle_temp
if exist "%TEMP_DIR%" rmdir /s /q "%TEMP_DIR%"
mkdir "%TEMP_DIR%"

echo [1/4] Baixando Gradle portatil (isso pode demorar)...
echo       (Sera apagado depois da compilacao)
echo.

REM Baixar Gradle usando PowerShell
powershell -Command "& {Invoke-WebRequest -Uri 'https://services.gradle.org/distributions/gradle-8.10.2-bin.zip' -OutFile '%TEMP_DIR%\gradle.zip'}"

if %errorlevel% neq 0 (
    echo [ERRO] Falha ao baixar Gradle.
    echo Verifique sua conexao com a internet.
    rmdir /s /q "%TEMP_DIR%"
    pause
    exit /b 1
)

echo [2/4] Extraindo Gradle...
powershell -Command "& {Expand-Archive -Path '%TEMP_DIR%\gradle.zip' -DestinationPath '%TEMP_DIR%' -Force}"

REM Encontrar o diretorio do Gradle
for /d %%i in ("%TEMP_DIR%\gradle-*") do set GRADLE_DIR=%%i

echo [3/4] Compilando o mod...
echo       (Isso pode demorar alguns minutos na primeira vez)
echo.

"%GRADLE_DIR%\bin\gradle.bat" build

if %errorlevel% equ 0 (
    echo.
    echo ============================================
    echo   COMPILACAO BEM-SUCEDIDA!
    echo ============================================
    echo.
    echo O arquivo .jar esta em:
    echo build\libs\fox-taming-mod-1.0.0.jar
    echo.
    
    REM Abrir pasta
    start build\libs
    
    echo [4/4] Limpando arquivos temporarios...
    rmdir /s /q "%TEMP_DIR%"
    echo [OK] Arquivos temporarios removidos!
    echo.
    echo Nada foi instalado permanentemente no seu PC.
) else (
    echo.
    echo ============================================
    echo   ERRO NA COMPILACAO
    echo ============================================
    echo.
    rmdir /s /q "%TEMP_DIR%"
)

echo.
pause
