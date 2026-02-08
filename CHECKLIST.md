# ✅ CHECKLIST - Configuração e Execução Local

## 📋 PRÉ-REQUISITOS

### 1. Software Necessário
- [ ] Node.js 16+ instalado
  - Verificar: `node --version`
  - Download: https://nodejs.org/

- [ ] Python 3.8+ instalado
  - Verificar: `python --version` ou `python3 --version`
  - Download: https://www.python.org/

- [ ] Yarn instalado
  - Verificar: `yarn --version`
  - Instalar: `npm install -g yarn`

- [ ] MySQL instalado e rodando
  - Verificar: MySQL Workbench ou `mysql --version`
  - Download: https://dev.mysql.com/downloads/

### 2. Banco de Dados
- [ ] MySQL rodando em `127.0.0.1:3306`
- [ ] Usuário `root` com senha `14092002` configurado
- [ ] Banco de dados `Fox` criado
  - Executar: `CREATE DATABASE Fox;`
  - Ou usar o arquivo: `setup_database.sql`

---

## 🚀 INSTALAÇÃO E EXECUÇÃO

### BACKEND (Terminal 1)

#### Windows:
- [ ] Abrir terminal no diretório do projeto
- [ ] Executar: `start_backend.bat`
- [ ] Aguardar mensagem: "Uvicorn running on http://127.0.0.1:8001"
- [ ] Verificar: http://localhost:8001/docs (deve abrir a documentação)

#### Linux/Mac:
- [ ] Abrir terminal no diretório do projeto
- [ ] Executar: `./start_backend.sh`
- [ ] Aguardar mensagem: "Uvicorn running on http://127.0.0.1:8001"
- [ ] Verificar: http://localhost:8001/docs

#### Manual (qualquer SO):
```bash
cd backend
pip install -r requirements.txt
uvicorn server:app --reload --host 127.0.0.1 --port 8001
```

### FRONTEND (Terminal 2)

#### Windows:
- [ ] Abrir NOVO terminal no diretório do projeto
- [ ] Executar: `start_frontend.bat`
- [ ] Aguardar mensagem: "webpack compiled successfully"
- [ ] Verificar: http://localhost:3000 (deve abrir o app)

#### Linux/Mac:
- [ ] Abrir NOVO terminal no diretório do projeto
- [ ] Executar: `./start_frontend.sh`
- [ ] Aguardar mensagem: "webpack compiled successfully"
- [ ] Verificar: http://localhost:3000

#### Manual (qualquer SO):
```bash
cd frontend
cp .env.local .env    # Windows: copy .env.local .env
yarn install
yarn dev
```

---

## 🧪 TESTES

### 1. Testar Backend Diretamente
- [ ] Abrir: http://localhost:8001/docs
- [ ] Testar endpoint GET `/api/`
  - Deve retornar: `{"message": "Hello World"}`

- [ ] Testar endpoint POST `/api/status`
  - Body: `{"client_name": "Teste"}`
  - Deve retornar objeto com id, client_name e timestamp

- [ ] Testar endpoint GET `/api/status`
  - Deve retornar array de objetos

### 2. Testar Frontend
- [ ] Abrir: http://localhost:3000
- [ ] Abrir Console do navegador (F12)
- [ ] Deve aparecer mensagem: "Hello World"
- [ ] Página deve carregar sem erros

### 3. Testar Integração Frontend-Backend
- [ ] Com frontend e backend rodando
- [ ] Abrir http://localhost:3000
- [ ] Verificar no Console se a chamada à API foi bem-sucedida
- [ ] Não deve haver erros de CORS

### 4. Testar Banco de Dados
- [ ] Abrir MySQL Workbench ou cliente MySQL
- [ ] Conectar ao banco `Fox`
- [ ] Executar: `SELECT * FROM status_checks;`
- [ ] Deve mostrar a tabela criada automaticamente

---

## ✅ VALIDAÇÃO FINAL

### URLs Funcionando:
- [ ] Frontend: http://localhost:3000 ✅
- [ ] Backend API: http://localhost:8001 ✅
- [ ] Documentação: http://localhost:8001/docs ✅

### Logs sem Erros:
- [ ] Backend: Sem erros de conexão MySQL ✅
- [ ] Frontend: Webpack compilado com sucesso ✅
- [ ] Console navegador: Sem erros ✅

### Funcionalidades:
- [ ] API respondendo corretamente ✅
- [ ] Frontend carregando ✅
- [ ] Comunicação frontend-backend funcionando ✅
- [ ] Dados sendo salvos no MySQL ✅

---

## 🆘 PROBLEMAS COMUNS

### ❌ Backend: "Can't connect to MySQL"
**Solução:**
1. Verificar se MySQL está rodando
2. Conferir credenciais em `backend/.env`
3. Testar conexão com MySQL Workbench
4. Verificar se banco `Fox` existe

### ❌ Frontend: "EADDRINUSE: address already in use :::3000"
**Solução:**
1. Porta 3000 em uso
2. Encerrar processo ou usar outra porta
3. Windows: `netstat -ano | findstr :3000`
4. Linux/Mac: `lsof -i :3000`

### ❌ Frontend: "Network Error" ao chamar API
**Solução:**
1. Verificar se backend está rodando em localhost:8001
2. Conferir se arquivo `frontend/.env` existe
3. Deve conter: `REACT_APP_BACKEND_URL=http://localhost:8001`
4. Reiniciar frontend após alterar .env

### ❌ Backend: "Module not found"
**Solução:**
1. Reinstalar dependências: `pip install -r requirements.txt`
2. Verificar se está no ambiente virtual correto
3. Python 3.8+ instalado

### ❌ Frontend: Dependências não instaladas
**Solução:**
1. Limpar cache: `yarn cache clean`
2. Reinstalar: `yarn install`
3. Se persistir, deletar `node_modules` e `yarn.lock`, depois `yarn install`

---

## 📞 PRÓXIMOS PASSOS

Após tudo funcionando:
- [ ] Explorar a documentação da API em `/docs`
- [ ] Adicionar novos endpoints no backend
- [ ] Criar novos componentes no frontend
- [ ] Integrar novos recursos

---

## 📚 ARQUIVOS IMPORTANTES

- **README.md** - Guia rápido
- **INSTRUCOES_LOCAL.md** - Documentação detalhada
- **setup_database.sql** - Script de setup do MySQL
- **backend/.env** - Configurações do banco de dados
- **frontend/.env.local** - Template de configuração do frontend

---

**🎉 Parabéns! Seu ambiente está pronto para desenvolvimento!**
