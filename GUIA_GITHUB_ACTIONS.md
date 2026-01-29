# 🌐 Compilar no GitHub (SEM INSTALAR NADA) - MÉTODO MAIS FÁCIL!

## ✅ Vantagens:
- ✅ **100% Grátis**
- ✅ **Não instala NADA no seu PC**
- ✅ **Compila automaticamente na nuvem**
- ✅ **Você só baixa o .jar pronto**

---

## 📋 Passo a Passo Completo:

### **1. Criar Conta no GitHub**
1. Acesse: https://github.com
2. Clique em **Sign up**
3. Crie uma conta grátis (use seu email)

---

### **2. Criar um Repositório**
1. Depois de fazer login, clique no **+** no canto superior direito
2. Clique em **New repository**
3. Nome: `fox-taming-mod`
4. Marque: **Public**
5. Clique em **Create repository**

---

### **3. Fazer Upload dos Arquivos**

**Opção A - Pelo site (mais fácil):**

1. Na página do repositório, clique em **uploading an existing file**
2. Arraste TODOS os arquivos da pasta `fox-taming-mod` para lá
3. Escreva uma mensagem: "Adicionando mod de raposas"
4. Clique em **Commit changes**

**IMPORTANTE:** Faça upload de TODOS os arquivos e pastas, incluindo:
- `src/`
- `gradle/`
- `.github/`
- `build.gradle`
- `settings.gradle`
- `gradle.properties`
- `gradlew`
- `gradlew.bat`

---

### **4. Ativar GitHub Actions**

1. No repositório, clique na aba **Actions**
2. Se aparecer para habilitar, clique em **I understand my workflows, go ahead and enable them**
3. Espere a compilação automática começar (leva 2-5 minutos)

---

### **5. Baixar o Mod Compilado**

1. Quando a compilação terminar (bolinha verde ✅), clique no workflow
2. Role para baixo até **Artifacts**
3. Clique em **fox-taming-mod** para baixar
4. Extraia o arquivo ZIP
5. **Pronto!** Você tem o `fox-taming-mod-1.0.0.jar` 🎉

---

## 🔄 Para Compilar Novamente:

1. Vá em **Actions**
2. Clique em **Compilar Mod** (à esquerda)
3. Clique em **Run workflow** → **Run workflow**
4. Aguarde e baixe o novo .jar em Artifacts

---

## 🎥 Resumo Visual:

```
GitHub.com 
    → Sign up (criar conta)
    → New repository (criar repositório)
    → Upload files (enviar arquivos do mod)
    → Actions (compilação automática)
    → Download artifact (baixar .jar pronto)
```

---

## ❓ Problemas Comuns:

**"Actions não aparece":**
- Certifique-se de ter feito upload da pasta `.github/workflows/`

**"Compilação falhou":**
- Verifique se TODOS os arquivos foram enviados
- Clique no erro para ver detalhes

**"Não encontro os Artifacts":**
- Espere a compilação terminar (bolinha verde)
- Role até o final da página do workflow

---

## 💡 Dica:

Depois que funcionar uma vez, você pode fazer mudanças no código pelo próprio GitHub e ele recompila automaticamente!

---

## 📝 Arquivos Necessários:

✅ Já incluí no projeto:
- `.github/workflows/build.yml` (configuração de compilação)

Só fazer upload de tudo! 🦊
