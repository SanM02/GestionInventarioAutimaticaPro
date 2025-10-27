@echo off
chcp 65001 >nul 2>&1
title Crear Producto con Stock = 1
color 0C

echo.
echo ═══════════════════════════════════════════════════════════════
echo                🚨 CREAR PRODUCTO CON STOCK = 1 🚨
echo ═══════════════════════════════════════════════════════════════
echo.

echo 🎯 Este script pondrá SOLO UN producto con stock = 1
echo    para que veas el toast simple.
echo.

echo ¿Continuar? (S/N)
set /p respuesta="> "
if /i not "%respuesta%"=="S" (
    echo ❌ Cancelado.
    pause
    exit /b 0
)

echo.
echo 🔄 Configurando UN producto con stock = 1...

REM Poner solo el primer producto con stock = 1
docker exec inventarioapp_distribucion-db-1 psql -U inventario_user -d inventario_ferreteria -c "UPDATE inventario_producto SET stock_disponible = 1 WHERE id = (SELECT id FROM inventario_producto LIMIT 1);"

echo.
echo ✅ ¡Listo! Ahora hay UN producto con stock = 1
echo.
echo 🌐 Abre la aplicación y verás UN SOLO toast:
echo    http://localhost:4200
echo.
echo 💡 El toast dirá algo como:
echo    "🚨 Stock Crítico: [Nombre Producto]: Solo queda 1 unidad"
echo.

pause