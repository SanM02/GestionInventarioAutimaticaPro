@echo off
chcp 65001 >nul 2>&1
title Verificar Base de Datos - Inventario
color 0B

echo.
echo ═══════════════════════════════════════════════════════════════
echo            🔍 VERIFICAR BASE DE DATOS - INVENTARIO 🔍
echo ═══════════════════════════════════════════════════════════════
echo.

echo 📊 Configuración según docker-compose.yml:
echo    • Base de datos: inventario_ferreteria
echo    • Usuario:       inventario_user
echo    • Contraseña:    123456789
echo    • Puerto:        5432
echo.

echo 🔍 Verificando si Docker está ejecutándose...
docker ps --filter "name=inventarioapp" --format "table {{.Names}}\t{{.Status}}" 2>nul
if errorlevel 1 (
    echo ❌ Docker no está ejecutándose o no hay contenedores activos
    echo.
    echo 💡 Para iniciar el sistema ejecuta: INICIAR_INVENTARIO.bat
    pause
    exit /b 1
)

echo.
echo 🗄️ Verificando conexión a la base de datos...
docker exec inventarioapp_distribucion-db-1 psql -U inventario_user -d inventario_ferreteria -c "\l" 2>nul
if errorlevel 1 (
    echo ❌ No se pudo conectar a la base de datos
    echo.
) else (
    echo ✅ Conexión a la base de datos exitosa
    echo.
)

echo 📋 Información de tablas en la base de datos:
docker exec inventarioapp_distribucion-db-1 psql -U inventario_user -d inventario_ferreteria -c "\dt" 2>nul

echo.
echo 📊 Contando registros en las tablas principales:
echo.
echo 🏷️ Categorías:
docker exec inventarioapp_distribucion-db-1 psql -U inventario_user -d inventario_ferreteria -c "SELECT COUNT(*) as total_categorias FROM inventario_categoria;" 2>nul

echo.
echo 📦 Productos:
docker exec inventarioapp_distribucion-db-1 psql -U inventario_user -d inventario_ferreteria -c "SELECT COUNT(*) as total_productos FROM inventario_producto;" 2>nul

echo.
echo 👥 Usuarios del sistema:
docker exec inventarioapp_distribucion-db-1 psql -U inventario_user -d inventario_ferreteria -c "SELECT username, is_superuser, date_joined FROM auth_user;" 2>nul

echo.
echo 🔗 Verificando volumen de Docker:
docker volume inspect inventarioapp_distribucion_postgres_data 2>nul | findstr "Mountpoint"

echo.
echo ✅ Verificación completada
echo.
pause