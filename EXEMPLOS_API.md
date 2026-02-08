# 📡 Exemplos de Uso da API

## 🌐 Base URL
```
http://localhost:8001
```

---

## 📍 Endpoints Disponíveis

### 1. GET `/api/` - Hello World
**Descrição:** Endpoint de teste básico

**Request:**
```bash
curl http://localhost:8001/api/
```

**Response:**
```json
{
  "message": "Hello World"
}
```

---

### 2. POST `/api/status` - Criar Status Check
**Descrição:** Cria um novo registro de status check no banco de dados

**Request:**
```bash
curl -X POST http://localhost:8001/api/status \
  -H "Content-Type: application/json" \
  -d '{"client_name": "Cliente Exemplo"}'
```

**Request Body:**
```json
{
  "client_name": "Cliente Exemplo"
}
```

**Response (Success - 200):**
```json
{
  "id": "a1b2c3d4-e5f6-7890-abcd-ef1234567890",
  "client_name": "Cliente Exemplo",
  "timestamp": "2025-08-15T14:30:00.123456+00:00"
}
```

**Response (Error - 500):**
```json
{
  "detail": "Mensagem de erro"
}
```

---

### 3. GET `/api/status` - Listar Status Checks
**Descrição:** Retorna todos os status checks salvos (máximo 1000, ordenados por data)

**Request:**
```bash
curl http://localhost:8001/api/status
```

**Response:**
```json
[
  {
    "id": "a1b2c3d4-e5f6-7890-abcd-ef1234567890",
    "client_name": "Cliente 1",
    "timestamp": "2025-08-15T14:30:00.123456+00:00"
  },
  {
    "id": "b2c3d4e5-f6a7-8901-bcde-f12345678901",
    "client_name": "Cliente 2",
    "timestamp": "2025-08-15T13:20:00.654321+00:00"
  }
]
```

---

## 🧪 Exemplos com Diferentes Ferramentas

### JavaScript (Fetch API)

```javascript
// GET - Hello World
fetch('http://localhost:8001/api/')
  .then(response => response.json())
  .then(data => console.log(data));

// POST - Criar Status Check
fetch('http://localhost:8001/api/status', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json',
  },
  body: JSON.stringify({
    client_name: 'Meu Cliente'
  })
})
  .then(response => response.json())
  .then(data => console.log(data));

// GET - Listar Status Checks
fetch('http://localhost:8001/api/status')
  .then(response => response.json())
  .then(data => console.log(data));
```

### JavaScript (Axios) - Usado no Frontend

```javascript
import axios from 'axios';

const API = 'http://localhost:8001/api';

// GET - Hello World
axios.get(`${API}/`)
  .then(response => console.log(response.data))
  .catch(error => console.error(error));

// POST - Criar Status Check
axios.post(`${API}/status`, {
  client_name: 'Meu Cliente'
})
  .then(response => console.log(response.data))
  .catch(error => console.error(error));

// GET - Listar Status Checks
axios.get(`${API}/status`)
  .then(response => console.log(response.data))
  .catch(error => console.error(error));
```

### Python (Requests)

```python
import requests

BASE_URL = 'http://localhost:8001/api'

# GET - Hello World
response = requests.get(f'{BASE_URL}/')
print(response.json())

# POST - Criar Status Check
response = requests.post(
    f'{BASE_URL}/status',
    json={'client_name': 'Meu Cliente'}
)
print(response.json())

# GET - Listar Status Checks
response = requests.get(f'{BASE_URL}/status')
print(response.json())
```

### PowerShell

```powershell
# GET - Hello World
Invoke-RestMethod -Uri "http://localhost:8001/api/" -Method Get

# POST - Criar Status Check
$body = @{
    client_name = "Meu Cliente"
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:8001/api/status" `
  -Method Post `
  -ContentType "application/json" `
  -Body $body

# GET - Listar Status Checks
Invoke-RestMethod -Uri "http://localhost:8001/api/status" -Method Get
```

---

## 🔍 Testando com a Documentação Interativa

Acesse **http://localhost:8001/docs** para uma interface interativa onde você pode:

1. ✅ Ver todos os endpoints disponíveis
2. ✅ Testar cada endpoint diretamente no navegador
3. ✅ Ver exemplos de request e response
4. ✅ Ver o schema de dados (Pydantic models)

---

## 📊 Estrutura de Dados

### StatusCheck
```typescript
{
  id: string,           // UUID v4 gerado automaticamente
  client_name: string,  // Nome do cliente (obrigatório)
  timestamp: datetime   // Data/hora UTC gerada automaticamente
}
```

### StatusCheckCreate (Input)
```typescript
{
  client_name: string   // Nome do cliente (obrigatório)
}
```

---

## 🎯 Casos de Uso Práticos

### 1. Sistema de Monitoramento
```javascript
// Registrar status de um cliente
async function registrarStatus(clientName) {
  try {
    const response = await axios.post('http://localhost:8001/api/status', {
      client_name: clientName
    });
    console.log('Status registrado:', response.data);
  } catch (error) {
    console.error('Erro ao registrar:', error);
  }
}

// Obter histórico
async function obterHistorico() {
  try {
    const response = await axios.get('http://localhost:8001/api/status');
    console.log('Histórico:', response.data);
  } catch (error) {
    console.error('Erro ao obter histórico:', error);
  }
}
```

### 2. Dashboard de Status
```javascript
// Atualizar dashboard a cada 5 segundos
setInterval(async () => {
  const response = await axios.get('http://localhost:8001/api/status');
  atualizarDashboard(response.data);
}, 5000);
```

### 3. Integração com Sistema Externo
```python
import requests
from datetime import datetime

def sincronizar_status(clientes):
    """Sincroniza status de múltiplos clientes"""
    for cliente in clientes:
        response = requests.post(
            'http://localhost:8001/api/status',
            json={'client_name': cliente['nome']}
        )
        if response.status_code == 200:
            print(f"✅ {cliente['nome']} sincronizado")
        else:
            print(f"❌ Erro ao sincronizar {cliente['nome']}")
```

---

## 🛡️ Tratamento de Erros

### Códigos de Status HTTP

| Código | Descrição |
|--------|-----------|
| 200 | Sucesso |
| 400 | Bad Request (dados inválidos) |
| 500 | Erro interno do servidor |

### Exemplo de Tratamento

```javascript
async function criarStatusCheck(clientName) {
  try {
    const response = await axios.post('http://localhost:8001/api/status', {
      client_name: clientName
    });
    
    return {
      success: true,
      data: response.data
    };
    
  } catch (error) {
    if (error.response) {
      // Servidor respondeu com erro
      return {
        success: false,
        error: error.response.data.detail,
        status: error.response.status
      };
    } else if (error.request) {
      // Requisição foi feita mas sem resposta
      return {
        success: false,
        error: 'Servidor não respondeu'
      };
    } else {
      // Erro na configuração da requisição
      return {
        success: false,
        error: error.message
      };
    }
  }
}
```

---

## 🔐 CORS (Cross-Origin Resource Sharing)

O backend está configurado para aceitar requisições de qualquer origem:

```python
CORS_ORIGINS=*
```

Para produção, é recomendado especificar as origens permitidas:

```python
CORS_ORIGINS=http://localhost:3000,https://meusite.com
```

---

## 📈 Próximos Endpoints (Exemplos para Expansão)

```python
# Buscar por ID
GET /api/status/{id}

# Atualizar
PUT /api/status/{id}

# Deletar
DELETE /api/status/{id}

# Buscar por cliente
GET /api/status/by-client/{client_name}

# Buscar por período
GET /api/status/by-date?start=2025-08-01&end=2025-08-31
```

---

## 🎓 Recursos Adicionais

- **FastAPI Docs:** https://fastapi.tiangolo.com/
- **Pydantic:** https://docs.pydantic.dev/
- **aiomysql:** https://aiomysql.readthedocs.io/

---

**💡 Dica:** Use a documentação interativa em `/docs` para explorar e testar a API de forma visual!
