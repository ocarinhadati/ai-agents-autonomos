# 🚀 GUIA COMPLETO - Upload para Hostinger

## ✅ Passo 1: Baixar todos os arquivos do GitHub

1. Abra: https://github.com/ocarinhadati/ai-agents-autonomos
2. Clique no botão verde **Code**
3. Clique em **Download ZIP**
4. Extraia o ZIP em sua máquina

## 📁 Estrutura de Pastas (após extrair)

```
ai-agents-autonomos-main/
├── config.php              ← EDITAR COM SEUS DADOS
├── index.php
├── dashboard.html
├── database.sql            ← IMPORTAR NO PHPMYADMIN
├── models/
│   ├── User.php
│   ├── Agent.php
│   ├── Task.php
│   └── Content.php
├── services/
│   └── AIService.php
├── logs/                   ← Criar pasta vazia
├── uploads/                ← Criar pasta vazia
└── README.md
```

## 🔑 Passo 2: Configurar dados

Antes de fazer upload, edite o arquivo **config.php**:

```php
// Mude para seus dados:
define('DB_USER', 'seu_usuario_mysql_da_hostinger');
define('DB_PASS', 'sua_senha_mysql');
define('DB_NAME', 'seu_nome_banco_de_dados');
```

### Onde encontrar na Hostinger?

1. Acesse o **cPanel** (painel.hostinger.com.br)
2. Vá em **Banco de Dados MySQL**
3. Copie: `Usuário MySQL`, `Senha`, `Nome do Banco`

## 📤 Passo 3: Upload via FTP

### Opção A: Usar FileZilla (Recomendado)

1. Baixe: https://filezilla-project.org/
2. No cPanel, vá em **Contas FTP**
3. Clique em **Criar Nova Conta FTP**
4. Use `seu_usuario@seu_dominio.com` e uma senha forte
5. Copie o Host (ex: `ftp.seu_dominio.com`)

No FileZilla:
- **Host**: `ftp.seu_dominio.com`
- **Usuário**: `seu_usuario@seu_dominio.com`
- **Senha**: sua_senha
- **Porta**: 21

Clique em **Conectar**

### Opção B: Usar cPanel File Manager

1. No cPanel, vá em **Gerenciador de Arquivos**
2. Clique em **public_html**
3. Clique em **Upload** (ícone de seta para cima)
4. Selecione todos os arquivos do projeto e envie

## 📊 Passo 4: Importar Banco de Dados

1. No cPanel, vá em **phpMyAdmin**
2. Clique em **Importar**
3. Selecione o arquivo **database.sql**
4. Clique em **Executar**

## ✔️ Passo 5: Criar Pastas Necessárias

No FileZilla ou File Manager, crie (se não existirem):
- Pasta `logs` (vazia)
- Pasta `uploads` (vazia)

Clique direito → **Create Directory**

## 🔐 Passo 6: Definir Permissões

No File Manager:
1. Clique em `logs` → direito → **Change Permissions**
2. Defina para `755`
3. Faça o mesmo para `uploads`

## 🧪 Passo 7: Testar

Abra no navegador:
```
https://seudominio.com
```

Você deve ver o Dashboard!

## 🚨 Troubleshooting

### "Erro ao conectar ao banco de dados"
- Verifique credenciais em `config.php`
- Verifique se MySQL está ativo no cPanel

### "Erro 403 - Acesso Proibido"
- Verifique permissões das pastas (755)
- Verifique se index.php está na raiz

### "Erro 500 - Internal Server Error"
- Verifique logs do PHP no cPanel
- Adicione `display_errors = On` em php.ini

## 📝 Próximos Passos

1. ✅ Configurar chaves de API (OpenAI, Hugging Face)
2. ✅ Criar primeiro agente
3. ✅ Testar criação de conteúdo
4. ✅ Conectar redes sociais

## 💡 Dicas

- **Backup regular**: Faça download dos arquivos regularmente
- **Logs**: Monitore `/logs/app.log` para erros
- **Segurança**: Use HTTPS (Let's Encrypt no cPanel)

## 📞 Suporte

Se tiver problemas, verifique:
1. Credenciais de banco de dados
2. Permissões de pastas (755)
3. Logs do PHP no cPanel
4. Espaço em disco disponível

---

**Dúvidas?** Deixe comentário ou abra uma issue no GitHub! 🎉
