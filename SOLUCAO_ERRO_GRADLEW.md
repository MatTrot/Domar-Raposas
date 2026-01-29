# ⚠️ SOLUÇÃO PARA ERRO "gradlew.bat não é reconhecido"

## Problema

O erro ocorre porque o `gradle-wrapper.jar` precisa ser baixado da internet, e não está incluído no projeto.

---

## ✅ SOLUÇÃO 1: Instalar Gradle (RECOMENDADO)

Esta é a solução mais fácil e rápida!

### Windows:

**Opção A - Usando Chocolatey:**
```cmd
choco install gradle
```

**Opção B - Manual:**
1. Baixe o Gradle em: https://gradle.org/releases/
2. Extraia para `C:\Gradle`
3. Adicione ao PATH:
   - Abra "Variáveis de Ambiente"
   - Adicione `C:\Gradle\gradle-8.10\bin` ao PATH
4. Reinicie o terminal

**Verificar instalação:**
```cmd
gradle --version
```

### Linux:

**Ubuntu/Debian:**
```bash
sudo apt update
sudo apt install gradle
```

**Arch:**
```bash
sudo pacman -S gradle
```

### Mac:

```bash
brew install gradle
```

---

## 🔨 Compilar Usando Gradle Instalado

Depois de instalar o Gradle, execute:

```bash
# Navegar até a pasta do projeto
cd fox-taming-mod

# Compilar
gradle build
```

**Pronto!** O arquivo `.jar` estará em `build/libs/fox-taming-mod-1.0.0.jar`

---

## ✅ SOLUÇÃO 2: Baixar o Gradle Wrapper

Se você tem conexão com internet ativa:

```bash
cd fox-taming-mod
gradle wrapper
./gradlew build  # Linux/Mac
gradlew.bat build  # Windows
```

Isso baixará o `gradle-wrapper.jar` e você poderá usar os scripts normalmente.

---

## ✅ SOLUÇÃO 3: Script de Compilação Alternativo

Criei scripts alternativos que usam Gradle instalado:

### Windows - `compilar-gradle.bat`

Extraia o ZIP atualizado e execute:
```cmd
compilar-gradle.bat
```

### Linux/Mac - `compilar-gradle.sh`

```bash
chmod +x compilar-gradle.sh
./compilar-gradle.sh
```

---

## 📋 Resumo Rápido

**Método mais fácil:**

1. Instale Gradle: https://gradle.org/install/
2. Execute: `gradle build`
3. Pegue o `.jar` em `build/libs/`

**Tempo:** 2-3 minutos

---

## 🆘 Ainda com problemas?

### Java não encontrado
```
Solução: Instale Java 21
https://adoptium.net/
```

### Gradle não encontrado após instalação
```
Solução: Adicione ao PATH ou reinicie o terminal
```

### Erro de permissão (Linux/Mac)
```bash
chmod +x gradlew
chmod +x *.sh
```

### Erros de compilação
```bash
# Limpar cache do Gradle
gradle clean

# Tentar novamente
gradle build --refresh-dependencies
```

---

## 💡 Dica

Depois de instalar o Gradle uma vez, você pode usá-lo para qualquer mod do Minecraft!
É uma ferramenta útil para ter no seu sistema.

---

## 📞 Suporte

Se ainda estiver com problemas, me mande:
1. Sistema operacional (Windows/Linux/Mac)
2. Versão do Java (`java -version`)
3. A mensagem de erro completa

Vou te ajudar! 🦊
