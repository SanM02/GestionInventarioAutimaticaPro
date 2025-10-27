@echo off
title Detener Sistema de Inventario
color 0C
cls

echo.
echo ===============================================
echo    🛑 DETENIENDO SISTEMA DE INVENTARIO
echo ===============================================
echo.

echo Deteniendo contenedores...
docker-compose down

echo.
echo ===============================================
echo         ✅ SISTEMA DETENIDO CORRECTAMENTE
echo ===============================================
echo.
echo Todos los servicios han sido detenidos:
echo   ❌ Base de datos PostgreSQL
echo   ❌ Backend Django
echo   ❌ Frontend Angular
echo.
echo Para volver a iniciar, ejecuta: INICIAR_INVENTARIO.bat
echo.
pause