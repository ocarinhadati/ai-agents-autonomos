# 🤖 AI Agents Autônomos - Plataforma de Gerenciamento de Redes Sociais

Plataforma web para hospedar agentes IA autônomos que gerenciam redes sociais (Instagram, TikTok, Facebook, X) com análise de tendências, criação de conteúdo e automação com aprovação do usuário.

## 📋 Funcionalidades

- ✅ **Agentes Autônomos** - Assistentes IA que trabalham independentemente
- ✅ **Dashboard de Controle** - Aprovar/rejeitar ações antes de publicar
- ✅ **Análise de Tendências** - Pesquisa de assuntos mais vendáveis
- ✅ **Criação de Conteúdo** - Imagens, vídeos, carrosséis, posts
- ✅ **Gestão de Redes Sociais** - Agendamento e publicação automática
- ✅ **Interação Humanizada** - Respostas naturais aos seguidores
- ✅ **Pesquisa de Produtos** - Análise de itens mais vendidos
- ✅ **Reuniões de Agentes** - Discussão colaborativa entre agentes

## 🛠️ Stack Tecnológico

- **Backend**: PHP 7.4+
- **Banco de Dados**: MySQL 5.7+
- **Frontend**: HTML5, CSS3, JavaScript (Vanilla)
- **APIs**: OpenAI, Hugging Face, Google Trends
- **Hospedagem**: Hostinger (ou servidor compartilhado)

## 📁 Estrutura do Projeto

```
ai-agents-autonomos/
├── config/              # Configurações gerais
├── public/              # Arquivos públicos (CSS, JS, imagens)
├── src/
│   ├── controllers/     # Controladores da aplicação
│   ├── models/          # Modelos de dados
│   ├── agents/          # Sistema de agentes
│   ├── services/        # Serviços (APIs, IA, etc)
│   └── utils/           # Utilitários
├── database/            # Scripts SQL
├── views/               # Templates HTML
└── index.php            # Ponto de entrada
```

## 🚀 Instalação & Setup

### Pré-requisitos
- PHP 7.4+
- MySQL 5.7+
- Composer (opcional, para dependências)

### Passo 1: Clonar repositório
```bash
git clone https://github.com/ocarinhadati/ai-agents-autonomos.git
cd ai-agents-autonomos
```

### Passo 2: Configurar banco de dados
```bash
mysql -u root -p < database/schema.sql
```

### Passo 3: Configurar credenciais
Editar `config/config.php` com suas credenciais:
- Chaves de API (OpenAI, Hugging Face, etc)
- Credenciais de redes sociais
- Dados de conexão MySQL

### Passo 4: Acessar
```
http://localhost/ai-agents-autonomos
```

## 📝 Como Usar

1. **Login** - Acesse o dashboard
2. **Configurar Nichos** - Defina o nicho de mercado
3. **Autorizar Agentes** - Aprove ações antes da execução
4. **Monitorar** - Acompanhe análises e publicações
5. **Ajustar** - Modifique estratégias conforme necessário

## 🔑 Variáveis de Ambiente

Criar arquivo `.env.local` na raiz:
```
DB_HOST=localhost
DB_USER=root
DB_PASS=sua_senha
DB_NAME=ai_agents
OPENAI_KEY=sua_chave_aqui
HF_API_KEY=sua_chave_aqui
```

## 📚 Documentação

- [Configuração Avançada](docs/SETUP.md)
- [API de Agentes](docs/AGENTS_API.md)
- [Deploy na Hostinger](docs/HOSTINGER_DEPLOY.md)

## 👨‍💻 Autor

**ocarinhadati** - Criador e mantenedor

## 📄 Licença

MIT License - Sinta-se livre para usar e modificar

---

**Pronto para começar?** Clone e comece os testes! 🚀
