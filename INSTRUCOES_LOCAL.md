# 🚀 Guia de Instalação e Execução Local

## 📋 Pré-requisitos

✅ Node.js instalado (versão 16 ou superior)  
✅ Python 3.8+ instalado  
✅ MySQL rodando localmente em `127.0.0.1:3306`  
✅ Banco de dados `Fox` criado no MySQL  

---

## 🗄️ Configuração do Banco de Dados MySQL

1. **Certifique-se que o MySQL está rodando:**
```bash
# Windows (Services)
# Ou abra o MySQL Workbench

# Linux/Mac
sudo service mysql status
```

2. **Crie o banco de dados Fox (se ainda não existe):**
```sql
CREATE DATABASE IF NOT EXISTS Fox CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

A tabela `status_checks` será criada automaticamente quando o backend iniciar!

---

## ⚙️ Configuração do Backend

### 1. Navegue até a pasta backend:
```bash
cd backend
```

### 2. Crie um ambiente virtual Python (opcional mas recomendado):
```bash
# Windows
python -m venv venv
venv\Scripts\activate

# Linux/Mac
python3 -m venv venv
source venv/bin/activate
```

### 3. Instale as dependências:
```bash
pip install -r requirements.txt
```

### 4. Verifique o arquivo `.env`:
O arquivo já está configurado com suas credenciais:
```env
MYSQL_HOST=127.0.0.1
MYSQL_PORT=3306
MYSQL_USER=root
MYSQL_PASSWORD=14092002
MYSQL_DATABASE=Fox
CORS_ORIGINS=*
```

### 5. Inicie o servidor backend:
```bash
uvicorn server:app --reload --host 127.0.0.1 --port 8001
```

✅ Backend rodando em: `http://localhost:8001`  
📚 Documentação da API: `http://localhost:8001/docs`

---

## 🎨 Configuração do Frontend

### 1. Abra um NOVO terminal e navegue até a pasta frontend:
```bash
cd frontend
```

### 2. Renomeie o arquivo de ambiente local:
```bash
# Windows
copy .env.local .env

# Linux/Mac
cp .env.local .env
```

### 3. Instale as dependências:
```bash
yarn install
```

### 4. Inicie o servidor de desenvolvimento:
```bash
yarn dev
```

✅ Frontend rodando em: `http://localhost:3000`

---

## 🧪 Testando a Aplicação

1. Abra o navegador em `http://localhost:3000`
2. Abra o Console do navegador (F12)
3. Você deverá ver a mensagem: `Hello World`

### Testar API diretamente:

**GET - Hello World:**
```bash
curl http://localhost:8001/api/
```

**POST - Criar Status Check:**
```bash
curl -X POST http://localhost:8001/api/status \
  -H "Content-Type: application/json" \
  -d "{\"client_name\": \"Teste Cliente\"}"
```

**GET - Listar Status Checks:**
```bash
curl http://localhost:8001/api/status
```

---

## 📁 Estrutura do Projeto

```
/
├── backend/
│   ├── server.py           # Servidor FastAPI com MySQL
│   ├── requirements.txt    # Dependências Python
│   └── .env               # Configurações do banco de dados
│
└── frontend/
    ├── src/
    │   ├── App.js         # Componente principal React
    │   └── index.js       # Entry point
    ├── package.json       # Dependências Node.js
    └── .env               # URL do backend (copiar de .env.local)
```

---

## 🛠️ Comandos Úteis

### Backend:
```bash
# Parar servidor: Ctrl + C

# Rodar em modo de desenvolvimento:
uvicorn server:app --reload --host 127.0.0.1 --port 8001

# Ver logs detalhados:
uvicorn server:app --reload --host 127.0.0.1 --port 8001 --log-level debug
```

### Frontend:
```bash
# Parar servidor: Ctrl + C

# Desenvolvimento:
yarn dev
# ou
yarn start

# Build para produção:
yarn build

# Rodar testes:
yarn test
```

---

## ❗ Solução de Problemas

### Backend não conecta ao MySQL:
- ✅ Verifique se o MySQL está rodando
- ✅ Confirme as credenciais no arquivo `backend/.env`
- ✅ Teste a conexão manual com MySQL Workbench

### Frontend não conecta ao Backend:
- ✅ Verifique se o backend está rodando em `http://localhost:8001`
- ✅ Confirme que o arquivo `frontend/.env` tem `REACT_APP_BACKEND_URL=http://localhost:8001`
- ✅ Limpe o cache: `yarn cache clean` e reinstale: `yarn install`

### Erro de porta já em uso:
```bash
# Backend (porta 8001)
# Windows: netstat -ano | findstr :8001
# Linux/Mac: lsof -i :8001

# Frontend (porta 3000)
# Windows: netstat -ano | findstr :3000
# Linux/Mac: lsof -i :3000
```

---

## 🎯 Próximos Passos

Agora você pode:
1. ✅ Desenvolver novas funcionalidades
2. ✅ Adicionar novos endpoints na API
3. ✅ Criar novos componentes React
4. ✅ Testar a integração frontend-backend

---

## 📞 Estrutura da API

### Endpoints Disponíveis:

**GET `/api/`**
- Retorna: `{"message": "Hello World"}`

**POST `/api/status`**
- Body: `{"client_name": "string"}`
- Retorna: Objeto StatusCheck criado

**GET `/api/status`**
- Retorna: Lista de todos os status checks

---

Boa codificação! 🚀
