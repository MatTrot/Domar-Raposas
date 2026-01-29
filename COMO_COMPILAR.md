# 🔨 Como Compilar o Mod - Guia Rápido

## Passo 1: Instalar Java 21

### Windows:
1. Baixe o Java 21 em: https://adoptium.net/
2. Execute o instalador
3. Marque a opção "Add to PATH"
4. Reinicie o terminal/prompt de comando

### Linux (Ubuntu/Debian):
```bash
sudo apt update
sudo apt install openjdk-21-jdk
```

### Mac:
```bash
brew install openjdk@21
```

### Verificar instalação:
```bash
java -version
```
Deve mostrar: `openjdk version "21.x.x"`

---

## Passo 2: Extrair o Projeto

1. Extraia o arquivo `fox-taming-mod-1.21.11.zip`
2. Abra o terminal/prompt de comando
3. Navegue até a pasta:

```bash
cd caminho/para/fox-taming-mod
```

---

## Passo 3: Compilar

### Windows:
```cmd
gradlew.bat build
```

### Linux/Mac:
```bash
chmod +x gradlew
./gradlew build
```

### O que vai acontecer:
1. ⏳ Download das dependências (primeira vez demora mais)
2. ⚙️ Compilação do código Java
3. 📦 Criação do arquivo `.jar`
4. ✅ Mensagem: `BUILD SUCCESSFUL`

**Tempo estimado:** 2-5 minutos na primeira vez, 30 segundos nas próximas.

---

## Passo 4: Localizar o Arquivo Compilado

Após a compilação bem-sucedida, o arquivo `.jar` estará em:

```
fox-taming-mod/
└── build/
    └── libs/
        └── fox-taming-mod-1.0.0.jar  ← ESTE É O MOD!
```

**Este arquivo `.jar` é o mod pronto para usar!**

---

## Passo 5: Instalar o Mod no Minecraft

1. **Instale o Fabric Loader:**
   - Baixe em: https://fabricmc.net/use/
   - Execute e selecione Minecraft 1.21.11
   - Clique em "Install"

2. **Baixe o Fabric API:**
   - Link: https://modrinth.com/mod/fabric-api
   - Baixe a versão para 1.21.11

3. **Coloque os arquivos na pasta mods:**

   **Windows:**
   ```
   %APPDATA%\.minecraft\mods\
   ```
   
   **Mac:**
   ```
   ~/Library/Application Support/minecraft/mods/
   ```
   
   **Linux:**
   ```
   ~/.minecraft/mods/
   ```

4. **Arquivos que devem estar na pasta mods:**
   - `fabric-api-0.141.1+1.21.11.jar`
   - `fox-taming-mod-1.0.0.jar`

5. **Iniciar o jogo:**
   - Abra o Minecraft Launcher
   - Selecione o perfil "fabric-loader-1.21.11"
   - Clique em "Jogar"

---

## ⚠️ Problemas Comuns

### "java não é reconhecido como comando"
**Solução:** Java não está no PATH
- Reinstale o Java marcando "Add to PATH"
- OU adicione manualmente nas variáveis de ambiente

### "Permission denied" (Linux/Mac)
**Solução:** Dê permissão ao gradlew
```bash
chmod +x gradlew
```

### Build falha com erro de internet
**Solução:** Problemas de rede
- Verifique sua conexão com a internet
- Tente novamente (o Gradle precisa baixar dependências)

### "Unsupported class file major version"
**Solução:** Versão errada do Java
- Certifique-se de ter Java 21, não 17 ou 8
- Execute: `java -version`

---

## 🚀 Compilação Rápida (após primeira vez)

Depois da primeira compilação, você pode recompilar rapidamente:

```bash
# Limpar build anterior + compilar
./gradlew clean build

# Ou apenas compilar (mais rápido)
./gradlew build
```

---

## 💡 Dicas Avançadas

### Testar sem instalar no Minecraft:
```bash
./gradlew runClient
```
Isso abre o Minecraft direto com o mod já carregado!

### Ver logs de compilação:
```bash
./gradlew build --info
```

### Compilar sem cache (se algo der errado):
```bash
./gradlew clean build --refresh-dependencies
```

---

## 📁 Estrutura Final

```
.minecraft/
└── mods/
    ├── fabric-api-0.141.1+1.21.11.jar
    └── fox-taming-mod-1.0.0.jar
```

Pronto! Agora é só jogar e domar raposas! 🦊✨
