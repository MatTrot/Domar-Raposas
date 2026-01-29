# Tutorial Completo - Compilação e Teste

## 📋 Pré-requisitos

Antes de começar, certifique-se de ter:
- **Java 21** instalado ([Download](https://adoptium.net/))
- **Git** (opcional, mas recomendado)

## 🏗️ Compilação

### 1. Preparar o Ambiente

**Verificar Java:**
```bash
java -version
```
Deve mostrar versão 21 ou superior.

### 2. Compilar o Mod

**No terminal/prompt de comando:**

```bash
# Navegue até a pasta do mod
cd caminho/para/fox-taming-mod

# Linux/Mac - dar permissão ao gradlew
chmod +x gradlew
./gradlew build

# Windows
gradlew.bat build
```

O processo vai:
1. Baixar as dependências necessárias
2. Compilar o código Java
3. Criar o arquivo .jar

### 3. Localizar o Mod Compilado

Após a compilação bem-sucedida, você encontrará:
- **Arquivo principal:** `build/libs/fox-taming-mod-1.0.0.jar`
- **Arquivo com sources:** `build/libs/fox-taming-mod-1.0.0-sources.jar`

Você só precisa do arquivo **fox-taming-mod-1.0.0.jar**

## 🧪 Testar o Mod

### Configuração de Teste Rápida

1. **Criar perfil de teste:**
   - Abra o Minecraft Launcher
   - Crie um novo perfil
   - Selecione a versão "fabric-loader-1.21.1"

2. **Adicionar os mods:**
   ```
   .minecraft/
   └── mods/
       ├── fabric-api-0.105.0+1.21.1.jar
       └── fox-taming-mod-1.0.0.jar
   ```

3. **Iniciar o jogo:**
   - Use o perfil Fabric
   - Entre em um mundo criativo ou sobrevivência

### Testes no Jogo

**Teste 1 - Spawnar Raposa:**
```
/summon minecraft:fox ~ ~ ~
```

**Teste 2 - Obter Bagas:**
```
/give @s minecraft:sweet_berries 64
```

**Teste 3 - Domar:**
1. Segure as bagas doces
2. Clique com botão direito na raposa
3. Repita até ver corações

**Teste 4 - Comandos:**
1. Clique com mão vazia - raposa senta
2. Clique novamente - raposa levanta
3. Ande - raposa deve seguir você

## 🐛 Debug e Desenvolvimento

### Ver Logs do Mod

**Localização dos logs:**
- Windows: `%APPDATA%\.minecraft\logs\latest.log`
- Mac: `~/Library/Application Support/minecraft/logs/latest.log`
- Linux: `~/.minecraft/logs/latest.log`

**Procure por:**
```
[FoxTamingMod] Fox Taming Mod inicializado!
```

### Recompilar Após Mudanças

```bash
# Limpar build anterior
./gradlew clean

# Compilar novamente
./gradlew build
```

### Desenvolver no IntelliJ IDEA

1. **Importar projeto:**
   - File → Open → Selecione a pasta fox-taming-mod
   - Aguarde o Gradle sincronizar

2. **Executar no ambiente de desenvolvimento:**
   ```bash
   ./gradlew runClient
   ```
   Isso abrirá o Minecraft com o mod já carregado!

## 📝 Modificar o Mod

### Ajustar a Chance de Domar

Edite `FoxTamingMod.java`, linha ~32:
```java
if (player.getRandom().nextInt(3) == 0) {
    // 33% de chance (1 em 3)
    // Mude para nextInt(2) = 50%
    // Mude para nextInt(5) = 20%
```

### Mudar o Item de Domar

Edite `FoxTamingMod.java`, linha ~29:
```java
if (!isTamed && stack.isOf(Items.SWEET_BERRIES)) {
    // Troque Items.SWEET_BERRIES por:
    // Items.APPLE (maçã)
    // Items.CARROT (cenoura)
    // Items.COOKED_RABBIT (coelho cozido)
```

### Adicionar Mais Comportamentos

No arquivo `FoxEntityMixin.java` você pode adicionar mais goals:
```java
this.goalSelector.add(7, new FleeEntityGoal(this, CreeperEntity.class, 6.0F, 1.0D, 1.2D));
// Faz a raposa fugir de creepers
```

## 🚀 Distribuir o Mod

### Criar Release

1. Compile a versão final:
```bash
./gradlew clean build
```

2. O arquivo estará em:
```
build/libs/fox-taming-mod-1.0.0.jar
```

### Publicar

Você pode publicar em:
- **Modrinth**: https://modrinth.com/
- **CurseForge**: https://www.curseforge.com/
- **GitHub Releases**: Para distribuição direta

## 💡 Dicas

- Use `./gradlew runClient` para testar sem instalar
- Mantenha backup dos seus mundos antes de testar
- Leia os logs se algo não funcionar
- O Fabric API é obrigatório!

Boa sorte com seu mod! 🦊
