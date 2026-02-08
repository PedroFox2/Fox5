#!/bin/bash

echo "===================================="
echo "  INICIANDO FRONTEND (React)"
echo "===================================="
echo ""

cd frontend

echo "Copiando arquivo de configuração local..."
if [ -f ".env.local" ]; then
    cp .env.local .env
    echo "Arquivo .env configurado para localhost!"
else
    echo "AVISO: Arquivo .env.local não encontrado!"
fi

echo ""
echo "Instalando/Atualizando dependências..."
yarn install

echo ""
echo "Iniciando servidor de desenvolvimento..."
echo "Frontend disponível em: http://localhost:3000"
echo ""

yarn dev
