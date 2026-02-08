@echo off
echo ====================================
echo   INICIANDO FRONTEND (React)
echo ====================================
echo.

cd frontend

echo Copiando arquivo de configuracao local...
if exist .env.local (
    copy /Y .env.local .env
    echo Arquivo .env configurado para localhost!
) else (
    echo AVISO: Arquivo .env.local nao encontrado!
)

echo.
echo Instalando/Atualizando dependencias...
call yarn install

echo.
echo Iniciando servidor de desenvolvimento...
echo Frontend disponivel em: http://localhost:3000
echo.

call yarn dev
