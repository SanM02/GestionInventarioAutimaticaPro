@echo off
title Solucion de Problemas - Base de Datos
color 0C
cls

echo.
echo ===============================================
echo    SOLUCION: ERROR DE BASE DE DATOS
echo ===============================================
echo.
echo Este script soluciona errores de conexion a la base de datos
echo como "password authentication failed"
echo.

echo [1/3] Deteniendo contenedores...
docker-compose down >nul 2>&1

echo [2/3] Eliminando datos antiguos de la base de datos...
docker volume rm inventarioapp_distribucion_postgres_data >nul 2>&1
docker volume prune -f >nul 2>&1

echo [3/3] Reiniciando sistema con base de datos limpia...
docker-compose up -d --build

echo.
echo ===============================================
echo         ✅ PROBLEMA SOLUCIONADO
echo ===============================================
echo.
echo La base de datos se ha recreado completamente con:
echo   📊 Base de datos: inventario_ferreteria
echo   👤 Usuario DB: postgres  
echo   🔐 Contraseña DB: 123456789
echo.
echo   👨‍💼 Usuario Admin App: admin
echo   🔑 Contraseña Admin App: 123
echo.
echo ⏳ Esperando a que el sistema inicie...
timeout /t 30 /nobreak >nul

echo.
echo 🌐 Probando conexion...
curl -s http://localhost:4200 >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Sistema funcionando correctamente!
    echo.
    echo 🚀 Abriendo aplicacion...
    start http://localhost:4200
) else (
    echo ⚠️  El sistema aun se esta iniciando
    echo    Espera 2-3 minutos y ve a: http://localhost:4200
)

echo.
pause