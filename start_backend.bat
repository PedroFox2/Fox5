@echo off
echo ====================================
echo   INICIANDO BACKEND (FastAPI)
echo ====================================
echo.

cd backend

echo Ativando ambiente virtual...
if exist venv\Scripts\activate.bat (
    call venv\Scripts\activate.bat
) else (
    echo AVISO: Ambiente virtual nao encontrado!
    echo Execute primeiro: python -m venv venv
    echo.
)

echo Instalando/Atualizando dependencias...
pip install -r requirements.txt

echo.
echo Iniciando servidor backend na porta 8001...
echo Documentacao da API: http://localhost:8001/docs
echo.

uvicorn server:app --reload --host 127.0.0.1 --port 8001
