# WattleWise

Guia grátis de poupança e investimento na Austrália, em português e inglês.
Site estático (GitHub Pages) com contas de usuário pelo Supabase.

## Arquivos

- `index.html`: o app inteiro (calculadora, cadastro e conteúdo liberado após o login)
- `privacidade.html`: política de privacidade (PT/EN)

## Configurar as contas (Supabase, grátis)

1. Crie uma conta em https://supabase.com e um projeto novo, na região **Sydney**.
2. Em **Project Settings → API**, copie o **Project URL** e a chave **anon / public**.
   Essa chave é pública por natureza e pode ficar no site. Nunca use a chave `service_role`.
3. Em `index.html`, preencha:
   ```js
   const WW_CONFIG={supabaseUrl:'https://SEU-PROJETO.supabase.co',supabaseKey:'SUA-CHAVE-ANON'};
   ```
4. Em **Authentication → URL Configuration**, coloque em **Site URL** e em **Redirect URLs**
   o endereço do site, por exemplo `https://SEU-USUARIO.github.io/wattlewise/`.
5. Os cadastrados aparecem em **Authentication → Users**.

Sem essa configuração o site funciona em **modo de demonstração**: o cadastro fica salvo só no navegador.

## Publicar no GitHub Pages

Repositório → **Settings → Pages** → Source: **Deploy from a branch**, branch `main`, pasta `/ (root)`.
O endereço fica `https://SEU-USUARIO.github.io/wattlewise/`.

## Antes de divulgar

- Preencha o e-mail de contato em `privacidade.html`.
- Confira as taxas dos bancos em `index.html` (lista `BANKS`): são estimativas de dez/2026.
