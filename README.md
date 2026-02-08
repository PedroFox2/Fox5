# 🚀 Projeto Full-Stack - React + FastAPI + MySQL

Aplicação full-stack moderna com React no frontend, FastAPI no backend e MySQL como banco de dados.

---

## ⚡ Início Rápido (Windows)

### Opção 1: Scripts Automáticos

**Terminal 1 - Backend:**
```bash
start_backend.bat
```

**Terminal 2 - Frontend:**
```bash
start_frontend.bat
```

### Opção 2: Manual

**Terminal 1 - Backend:**
```bash
cd backend
pip install -r requirements.txt
uvicorn server:app --reload --host 127.0.0.1 --port 8001
```

**Terminal 2 - Frontend:**
```bash
cd frontend
copy .env.local .env
yarn install
yarn dev
```

---

## ⚡ Início Rápido (Linux/Mac)

### Opção 1: Scripts Automáticos

**Terminal 1 - Backend:**
```bash
./start_backend.sh
```

**Terminal 2 - Frontend:**
```bash
./start_frontend.sh
```

### Opção 2: Manual

**Terminal 1 - Backend:**
```bash
cd backend
pip install -r requirements.txt
uvicorn server:app --reload --host 127.0.0.1 --port 8001
```

**Terminal 2 - Frontend:**
```bash
cd frontend
cp .env.local .env
yarn install
yarn dev
```

---

## 🗄️ Configuração do MySQL

**Credenciais configuradas:**
- Host: `127.0.0.1`
- Porta: `3306`
- Usuário: `root`
- Senha: `14092002`
- Banco: `Fox`

**Criar o banco de dados:**
```sql
CREATE DATABASE IF NOT EXISTS Fox CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

A tabela `status_checks` será criada automaticamente!

---

## 🌐 URLs da Aplicação

- **Frontend:** http://localhost:3000
- **Backend API:** http://localhost:8001
- **Documentação API:** http://localhost:8001/docs

---

## 📚 Documentação Completa

Veja o arquivo **[INSTRUCOES_LOCAL.md](INSTRUCOES_LOCAL.md)** para:
- ✅ Pré-requisitos detalhados
- ✅ Guia passo a passo completo
- ✅ Solução de problemas
- ✅ Estrutura do projeto
- ✅ Comandos úteis
- ✅ Como testar a API

---

## 🛠️ Tecnologias

**Frontend:**
- React 19
- React Router DOM
- Axios
- Tailwind CSS
- Radix UI Components

**Backend:**
- FastAPI
- Python 3.11
- aiomysql (MySQL async driver)
- Pydantic (validação de dados)

**Banco de Dados:**
- MySQL 8.0+

---

## 📁 Estrutura do Projeto

```
/
├── backend/
│   ├── server.py              # API FastAPI
│   ├── requirements.txt       # Dependências Python
│   └── .env                   # Configurações MySQL
│
├── frontend/
│   ├── src/
│   │   ├── App.js            # Componente principal
│   │   └── index.js          # Entry point
│   ├── package.json          # Dependências Node
│   ├── .env                  # Configuração (copiar de .env.local)
│   └── .env.local            # Template para ambiente local
│
├── start_backend.bat         # Script Windows - Backend
├── start_frontend.bat        # Script Windows - Frontend
├── start_backend.sh          # Script Linux/Mac - Backend
└── start_frontend.sh         # Script Linux/Mac - Frontend
```

---

## 🎯 Próximos Passos

1. ✅ Clone/baixe o projeto para sua máquina
2. ✅ Certifique-se que o MySQL está rodando
3. ✅ Crie o banco de dados `Fox`
4. ✅ Execute os scripts de inicialização
5. ✅ Acesse http://localhost:3000

---

## 🧪 Testando a API

### Via Navegador:
- Documentação interativa: http://localhost:8001/docs

### Via cURL:

```bash
# Hello World
curl http://localhost:8001/api/

# Criar status check
curl -X POST http://localhost:8001/api/status \
  -H "Content-Type: application/json" \
  -d "{\"client_name\": \"Teste\"}"

# Listar status checks
curl http://localhost:8001/api/status
```

---

## ❗ Problemas Comuns

### Backend não inicia:
- Verifique se o MySQL está rodando
- Confirme as credenciais no `backend/.env`
- Certifique-se que o banco `Fox` existe

### Frontend não conecta:
- Verifique se o backend está em http://localhost:8001
- Confirme que `frontend/.env` existe (copiar de `.env.local`)
- Limpe o cache: `yarn cache clean` e reinstale

### Porta em uso:
- Backend (8001): Encerre processos na porta 8001
- Frontend (3000): Encerre processos na porta 3000

---

## 📞 Suporte

Dúvidas? Consulte **[INSTRUCOES_LOCAL.md](INSTRUCOES_LOCAL.md)** para guia detalhado!

---

**Desenvolvido com ❤️ usando React, FastAPI e MySQL**
