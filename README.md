# 🎉 AI AGENTS AUTÔNOMOS - PRONTO PARA USAR!

Bem-vindo! Esta é uma plataforma **completa e funcional** para gerenciar agentes de IA que criam conteúdo para redes sociais.

## ⚡ QUICK START (5 minutos)

### 1. Baixar os arquivos
```
GitHub: https://github.com/ocarinhadati/ai-agents-autonomos
Clique em "Code" → "Download ZIP"
Extraia em sua máquina
```

### 2. Configurar arquivo `config.php`
```php
// Edite apenas estas linhas com seus dados Hostinger:
define('DB_USER', 'seu_usuario_mysql');
define('DB_PASS', 'sua_senha_mysql');
define('DB_NAME', 'seu_banco_dados');
```

### 3. Upload para Hostinger via FTP
- Use FileZilla ou File Manager do cPanel
- Coloque todos os arquivos em `public_html/`

### 4. Importar banco de dados
- No cPanel → phpMyAdmin → Importar
- Selecione o arquivo `database.sql`

### 5. Acessar
```
https://seudominio.com
Email: admin@test.com
Senha: password
```

## 📦 O que está incluído?

```
✅ Dashboard completo (HTML/CSS/JavaScript)
✅ Sistema de autenticação
✅ Gerenciamento de agentes
✅ Criação de conteúdo com IA
✅ Fila de aprovações
✅ Integração com OpenAI
✅ Banco de dados pronto
✅ Models PHP reutilizáveis
```

## 🤖 Funcionalidades

| Recurso | Status |
|---------|--------|
| Dashboard | ✅ Pronto |
| Criar Agentes | ✅ Pronto |
| Tarefas | ✅ Pronto |
| Conteúdo | ✅ Pronto |
| Aprovações | ✅ Pronto |
| Redes Sociais | 🚧 Em desenvolvimento |
| Analytics | 🚧 Em desenvolvimento |

## 📁 Arquivos Principais

```
index.php              → Ponto de entrada
config.php            → CONFIGURAÇÃO (editar!)
dashboard.html        → Interface visual
database.sql          → Banco de dados
models/               → Classes PHP
services/             → Serviços (IA, etc)
logs/                 → Registros
```

## 🔑 Chaves de API necessárias

### OpenAI (Obrigatório)
1. Vá para: https://platform.openai.com/api-keys
2. Crie uma chave
3. Adicione em `config.php`:
```php
define('OPENAI_API_KEY', 'sua_chave_aqui');
```

### Hugging Face (Opcional)
1. Vá para: https://huggingface.co/settings/tokens
2. Crie um token
3. Adicione em `config.php`

## 🚀 Próximos Passos

1. **Teste localmente** (não obrigatório)
   ```bash
   php -S localhost:8000
   ```

2. **Upload para Hostinger** (via FileZilla ou cPanel)

3. **Configure as APIs** (OpenAI, etc)

4. **Crie seu primeiro agente**

5. **Comece a criar conteúdo!**

## 📚 Documentação Completa

- 📖 **[HOSTINGER_SETUP.md](HOSTINGER_SETUP.md)** - Guia passo a passo
- 📖 **[USAGE_GUIDE.md](USAGE_GUIDE.md)** - Como usar a plataforma

## 💡 O que faz cada arquivo?

| Arquivo | Função |
|---------|--------|
| `index.php` | Roteia requisições |
| `dashboard.html` | Interface do usuário |
| `config.php` | Configurações do sistema |
| `models/User.php` | Gerencia usuários |
| `models/Agent.php` | Gerencia agentes |
| `models/Task.php` | Gerencia tarefas |
| `models/Content.php` | Gerencia conteúdo |
| `services/AIService.php` | Integra OpenAI |
| `database.sql` | Cria tabelas |

## 🛠️ Tecnologia

- **Backend**: PHP 7.4+
- **Database**: MySQL 5.7+
- **Frontend**: HTML5, CSS3, JavaScript
- **APIs**: OpenAI, Hugging Face
- **Hospedagem**: Hostinger (ou qualquer servidor com PHP)

## ⚠️ Requisitos Mínimos

- PHP 7.4 ou superior
- MySQL 5.7 ou superior
- 100MB de espaço em disco
- Suporte a cURL (para APIs)

## 🔐 Segurança

- ✅ Senhas criptografadas com bcrypt
- ✅ PDO prepared statements
- ✅ Estrutura de pastas protegida
- ⚠️ Mude a senha do admin após setup!

## 📞 Problemas Comuns

### Erro de conexão BD
```
Verifique em config.php:
- DB_USER
- DB_PASS
- DB_NAME
```

### Erro 403/404
```
Verifique permissões:
chmod 755 logs/
chmod 755 uploads/
```

### API não funciona
```
Certifique-se de:
- Chave de API está em config.php
- Chave é válida
- Tem créditos na conta
```

## 📖 Como Usar

1. **Criar Agente**: Clique em "+ Criar Agente"
2. **Atribuir Tarefa**: Vá em "Tarefas" e crie uma
3. **Aprovar Ação**: Em "Aprovações", revise e aprove
4. **Publicar**: Conteúdo é publicado automaticamente
5. **Monitorar**: Acompanhe em "Conteúdo"

## 🎯 Roadmap Futuro

- [ ] Publicação automática nas redes
- [ ] Análise de tendências em tempo real
- [ ] Dashboard com gráficos
- [ ] Agendamento de posts
- [ ] Responder comentários automaticamente
- [ ] Suporte a mais APIs

## 📝 Licença

Este projeto está disponível para uso pessoal e comercial.

## 🙋 Dúvidas?

- Abra uma **Issue** no GitHub
- Verifique os guias em Markdown
- Consulte a documentação

---

**Versão**: 1.0.0  
**Última atualização**: Junho 2026  
**Autor**: ocarinhadati

**Pronto para revolucionar seu marketing com IA?** 🚀
