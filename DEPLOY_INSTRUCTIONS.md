# Instruções de Deploy - bitu.com

## Opção 1: Deploy via Vercel CLI (Recomendado)

### Passo 1: Criar conta na Vercel
1. Acesse [https://vercel.com](https://vercel.com)
2. Clique em "Sign Up" e crie uma conta gratuita
3. Confirme seu email

### Passo 2: Gerar Token de Acesso
1. Faça login na sua conta Vercel
2. Vá em **Settings → Tokens**
3. Clique em "Create Token"
4. Dê um nome (ex: "bitu-deploy")
5. Copie o token gerado

### Passo 3: Deploy
```bash
cd ~/bitu_app
export VERCEL_TOKEN="seu_token_aqui"
vercel --prod --yes
```

## Opção 2: Deploy via GitHub + Vercel (Automático)

### Passo 1: Criar repositório no GitHub
```bash
cd ~/bitu_app
git init
git add .
git commit -m "Initial commit: bitu.com app"
git branch -M main
git remote add origin https://github.com/seu_usuario/bitu_app.git
git push -u origin main
```

### Passo 2: Conectar Vercel ao GitHub
1. Acesse [https://vercel.com/new](https://vercel.com/new)
2. Clique em "Import Git Repository"
3. Selecione seu repositório `bitu_app`
4. Clique em "Deploy"

Pronto! Seu app estará em produção em minutos.

## Resultado Final

Após o deploy, você receberá um URL como:
```
https://bitu-app.vercel.app
```

Você pode customizar o domínio ou conectar seu próprio domínio (bitu.com) nas configurações do Vercel.

---

**Dúvidas?** Consulte a documentação oficial:
- Vercel: https://vercel.com/docs
- Flutter Web: https://flutter.dev/docs/get-started/web
