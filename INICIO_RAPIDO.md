# 🦊 Fox Taming Mod - INÍCIO RÁPIDO

## ⚡ Compilação Rápida (3 passos)

### 1️⃣ Instale o Gradle

**Windows (Chocolatey):**
```cmd
choco install gradle
```

**Windows (Manual):**
- Baixe: https://gradle.org/releases/
- Extraia em `C:\Gradle`
- Adicione ao PATH

**Linux:**
```bash
sudo apt install gradle  # Ubuntu/Debian
```

**Mac:**
```bash
brew install gradle
```

### 2️⃣ Instale Java 21

Baixe em: https://adoptium.net/

### 3️⃣ Compile o Mod

**Execute o script:**

Windows:
```cmd
compilar-gradle.bat
```

Linux/Mac:
```bash
./compilar-gradle.sh
```

**OU manualmente:**
```bash
gradle build
```

---

## 📦 Onde está o mod compilado?

Após a compilação:
```
build/libs/fox-taming-mod-1.0.0.jar  ← ESTE É O MOD!
```

---

## 🎮 Como instalar no Minecraft?

1. **Instale Fabric Loader 0.16.9** para Minecraft 1.21.11
   - https://fabricmc.net/use/

2. **Baixe Fabric API 0.141.1+1.21.11**
   - https://modrinth.com/mod/fabric-api

3. **Coloque os arquivos na pasta mods:**
   - Windows: `%APPDATA%\.minecraft\mods\`
   - Linux: `~/.minecraft/mods/`
   - Mac: `~/Library/Application Support/minecraft/mods/`

4. **Jogue!**
   - Perfil: "fabric-loader-1.21.11"

---

## 🦊 Como usar no jogo?

1. Encontre uma raposa
2. Pegue **Bagas Doces** (Sweet Berries)
3. Clique com botão direito na raposa
4. Repita até ver corações ❤️
5. Pronto! A raposa é sua!

**Comandos:**
- Mão vazia = Sentar/Levantar
- Bagas doces = Curar

---

## ❓ Problemas?

### "gradlew.bat não é reconhecido"
→ Use `compilar-gradle.bat` ou instale Gradle
→ Leia: `SOLUCAO_ERRO_GRADLEW.md`

### "Java não encontrado"
→ Instale Java 21: https://adoptium.net/

### "Gradle não encontrado"
→ Instale Gradle: https://gradle.org/install/

---

## 📚 Documentação Completa

- `SOLUCAO_ERRO_GRADLEW.md` - Resolver erros do Gradle
- `COMO_COMPILAR.md` - Guia detalhado de compilação
- `GUIA_INSTALACAO.md` - Guia completo de instalação
- `README.md` - Documentação completa do mod

---

## 🚀 Pronto!

Depois de compilar, você terá o arquivo `.jar` pronto para usar!
Divirta-se domando raposas! 🦊✨
