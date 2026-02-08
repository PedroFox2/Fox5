#!/bin/bash

echo "===================================="
echo "  INICIANDO BACKEND (FastAPI)"
echo "===================================="
echo ""

cd backend

echo "Ativando ambiente virtual..."
if [ -d "venv" ]; then
    source venv/bin/activate
else
    echo "AVISO: Ambiente virtual não encontrado!"
    echo "Execute primeiro: python3 -m venv venv"
    echo ""
fi

echo "Instalando/Atualizando dependências..."
pip install -r requirements.txt

echo ""
echo "Iniciando servidor backend na porta 8001..."
echo "Documentação da API: http://localhost:8001/docs"
echo ""

uvicorn server:app --reload --host 127.0.0.1 --port 8001
