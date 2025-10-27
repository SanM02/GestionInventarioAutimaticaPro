@echo off
title Sistema de Inventario - Ferreteria Cabra
color 0A
cls

echo.
echo ===============================================
echo    SISTEMA DE INVENTARIO - FERRETERIA CABRA
echo ===============================================
echo.
echo Verificando Docker Desktop...

REM Verificar si Docker Desktop está ejecutándose
docker info >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo ❌ ERROR: Docker Desktop no esta ejecutandose
    echo.
    echo 💡 SOLUCION:
    echo    1. Abre Docker Desktop
    echo    2. Espera a que inicie completamente
    echo    3. Ejecuta este archivo nuevamente
    echo.
    pause
    exit /b 1
)

echo ✅ Docker Desktop detectado correctamente
echo.
echo 🚀 Iniciando sistema completo...
echo.

REM Detener contenedores previos si existen
docker-compose down >nul 2>&1

REM Construir e iniciar contenedores
echo [1/3] Construyendo contenedores...
docker-compose build --no-cache

echo [2/3] Iniciando servicios...
docker-compose up -d

echo [3/3] Esperando a que todos los servicios estén listos...
echo.
echo ⏳ Esto puede tomar 2-3 minutos la primera vez...
echo.

REM Esperar a que la base de datos esté lista
echo    📊 Esperando base de datos...
:check_db
timeout /t 3 /nobreak >nul
docker exec inventarioapp_distribucion-db-1 pg_isready -U postgres >nul 2>&1
if %errorlevel% neq 0 (
    echo    📊 Base de datos iniciando...
    goto check_db
)
echo    ✅ Base de datos lista

REM Esperar a que el backend esté listo
echo    🐍 Esperando backend Django...
:check_backend
timeout /t 3 /nobreak >nul
curl -s http://localhost:8000 >nul 2>&1
if %errorlevel% neq 0 (
    echo    🐍 Backend iniciando...
    goto check_backend
)
echo    ✅ Backend listo

REM Esperar a que Angular esté listo
echo    ⚡ Esperando frontend Angular...
:check_angular
timeout /t 3 /nobreak >nul
curl -s http://localhost:4200 >nul 2>&1
if %errorlevel% neq 0 (
    echo    ⚡ Frontend compilando...
    goto check_angular
)
echo    ✅ Frontend listo

cls
echo.
echo ===============================================
echo         🎉 APLICACION LISTA PARA USAR!
echo ===============================================
echo.
echo 🌐 Aplicacion Principal: http://localhost:4200
echo 🔧 Panel Admin:          http://localhost:8000/admin
echo 📊 API Backend:          http://localhost:8000
echo.
echo 👤 CREDENCIALES:
echo    Usuario: admin
echo    Contraseña: 123
echo.
echo 🚀 Abriendo aplicacion en tu navegador...
echo.

start http://localhost:4200

echo ===============================================
echo.
echo ✅ El sistema está corriendo correctamente
echo.
echo 🛑 Para DETENER la aplicacion:
echo    Ejecuta: DETENER_INVENTARIO.bat
echo    O cierra esta ventana
echo.
echo 📝 Los logs se muestran abajo (opcional):
echo.
pause

REM Mostrar logs en tiempo real (opcional)
docker-compose logs -f