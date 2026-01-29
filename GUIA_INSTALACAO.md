# Guia Rápido - Fox Taming Mod

## 📦 O que você precisa

1. **Minecraft 1.21.11** (Java Edition)
2. **Fabric Loader** - [Baixar aqui](https://fabricmc.net/use/)
3. **Fabric API** - [Baixar aqui](https://modrinth.com/mod/fabric-api)

## 🔧 Como Instalar

### Passo 1: Instalar Fabric Loader
1. Acesse https://fabricmc.net/use/
2. Baixe o instalador
3. Execute o instalador e selecione a versão 1.21.11
4. Clique em "Install"

### Passo 2: Baixar Fabric API
1. Acesse https://modrinth.com/mod/fabric-api
2. Baixe a versão para Minecraft 1.21.11
3. Coloque o arquivo .jar na pasta `mods` (veja abaixo)

### Passo 3: Compilar o Mod
Você tem duas opções:

**Opção A - Usando Gradle (recomendado):**
```bash
# Navegue até a pasta do mod
cd fox-taming-mod

# Linux/Mac:
./gradlew build

# Windows:
gradlew.bat build
```

O arquivo compilado estará em `build/libs/fox-taming-mod-1.0.0.jar`

**Opção B - Importar no IntelliJ/Eclipse:**
1. Abra a pasta do mod no IntelliJ IDEA ou Eclipse
2. Execute a tarefa Gradle "build"
3. O arquivo .jar estará em `build/libs/`

### Passo 4: Colocar na Pasta Mods
1. Localize sua pasta `.minecraft`:
   - **Windows**: `%APPDATA%\.minecraft`
   - **Mac**: `~/Library/Application Support/minecraft`
   - **Linux**: `~/.minecraft`
2. Entre na pasta `mods` (crie se não existir)
3. Coloque os arquivos:
   - `fabric-api-X.X.X.jar`
   - `fox-taming-mod-1.0.0.jar`

### Passo 5: Jogar!
1. Abra o Minecraft Launcher
2. Selecione o perfil "fabric-loader-1.21.11"
3. Clique em "Jogar"

## 🦊 Como Usar no Jogo

### Domar uma Raposa
1. **Encontre uma raposa** (em biomas de taiga ou taiga nevada)
2. **Pegue bagas doces** (Sweet Berries) - encontradas em arbustos nos mesmos biomas
3. **Clique com botão direito** na raposa segurando as bagas
4. **Repita até aparecer corações** ❤️ (chance de 33% por tentativa)

### Comandos Básicos
- **Sentar/Levantar**: Clique com a mão vazia na raposa domada
- **Curar**: Use mais bagas doces (cada uma cura 2 HP)
- **Guia**: Você pode prender raposas domadas com uma guia

### Comportamentos da Raposa Domada
✅ Segue você automaticamente  
✅ Te defende de mobs hostis  
✅ Pode sentar quando comandada  
✅ Se teleporta até você se ficar muito longe  
✅ Pode ser curada com bagas doces  
✅ Pode usar guia (leash)  

## ❓ Problemas Comuns

**O mod não aparece no jogo:**
- Verifique se o Fabric Loader está instalado
- Confirme que a Fabric API está na pasta mods
- Certifique-se de estar usando Minecraft 1.21.11

**A raposa não é domada:**
- Continue tentando! Há apenas 33% de chance por tentativa
- Use bagas doces (Sweet Berries), não outras comidas

**A raposa não me segue:**
- Verifique se ela não está sentada (clique nela com a mão vazia)
- Certifique-se de que ela realmente foi domada (deve ter corações)

## 🎮 Dicas

- Raposas domadas são excelentes companheiras de exploração
- Elas podem pegar itens no chão (como raposas normais)
- Use bagas doces para reproduzir raposas domadas
- Mantenha sua raposa sentada em casa durante batalhas perigosas

Divirta-se! 🦊✨
