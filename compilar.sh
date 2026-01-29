#!/bin/bash

echo "===================================="
echo "  Fox Taming Mod - Compilador"
echo "===================================="
echo ""

# Verificar se Java está instalado
if ! command -v java &> /dev/null; then
    echo "[ERRO] Java não encontrado!"
    echo "Por favor, instale Java 21:"
    echo "- Ubuntu/Debian: sudo apt install openjdk-21-jdk"
    echo "- Mac: brew install openjdk@21"
    echo "- Ou baixe em: https://adoptium.net/"
    exit 1
fi

echo "[OK] Java encontrado!"
echo ""

# Dar permissão ao gradlew
chmod +x gradlew

# Limpar builds anteriores
echo "[1/3] Limpando builds anteriores..."
./gradlew clean
echo ""

# Compilar o mod
echo "[2/3] Compilando o mod..."
./gradlew build
echo ""

# Verificar se compilou com sucesso
if [ $? -eq 0 ]; then
    echo "===================================="
    echo "  COMPILAÇÃO BEM-SUCEDIDA!"
    echo "===================================="
    echo ""
    echo "O arquivo .jar está em:"
    echo "build/libs/fox-taming-mod-1.0.0.jar"
    echo ""
    echo "[3/3] Listando arquivos compilados..."
    ls -lh build/libs/*.jar
    echo ""
    
    # Perguntar se quer copiar para pasta mods
    read -p "Deseja copiar para ~/.minecraft/mods? (s/n): " resposta
    if [ "$resposta" = "s" ] || [ "$resposta" = "S" ]; then
        mkdir -p ~/.minecraft/mods
        cp build/libs/fox-taming-mod-1.0.0.jar ~/.minecraft/mods/
        echo "[OK] Mod copiado para ~/.minecraft/mods/"
    fi
else
    echo "===================================="
    echo "  ERRO NA COMPILAÇÃO!"
    echo "===================================="
    echo ""
    echo "Verifique os erros acima."
    exit 1
fi

echo ""
echo "Pressione ENTER para sair..."
read
