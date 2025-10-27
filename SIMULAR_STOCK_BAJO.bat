@echo off
chcp 65001 >nul 2>&1
title Simular Stock Bajo - Prueba de Toasts
color 0E

echo.
echo ═══════════════════════════════════════════════════════════════
echo              🧪 SIMULAR STOCK BAJO - PRUEBA 🧪
echo ═══════════════════════════════════════════════════════════════
echo.

echo 🎯 Este script creará productos con stock bajo para probar
echo    el sistema de notificaciones Toast.
echo.
echo 📊 Se crearán productos con:
echo    • Stock crítico (menos de 3 unidades)
echo    • Stock bajo (menos del mínimo)
echo    • Stock normal (para comparar)
echo.

echo ¿Quieres proceder con la simulación? (S/N)
set /p respuesta="> "
if /i not "%respuesta%"=="S" (
    echo ❌ Simulación cancelada.
    pause
    exit /b 0
)

echo.
echo 🔄 Actualizando stock de algunos productos...

REM Actualizar productos existentes para simular stock bajo
echo 🚨 Configurando productos con stock crítico...
docker exec inventarioapp_distribucion-db-1 psql -U inventario_user -d inventario_ferreteria -c "UPDATE inventario_producto SET stock_disponible = 1 WHERE id IN (SELECT id FROM inventario_producto LIMIT 2);"

echo ⚠️ Configurando productos con stock bajo...
docker exec inventarioapp_distribucion-db-1 psql -U inventario_user -d inventario_ferreteria -c "UPDATE inventario_producto SET stock_disponible = 4, stock_minimo = 10 WHERE id IN (SELECT id FROM inventario_producto OFFSET 2 LIMIT 3);"

echo ✅ Configurando productos con stock normal...
docker exec inventarioapp_distribucion-db-1 psql -U inventario_user -d inventario_ferreteria -c "UPDATE inventario_producto SET stock_disponible = 25 WHERE id IN (SELECT id FROM inventario_producto OFFSET 5 LIMIT 5);"

echo.
echo ✅ Simulación completada!
echo.
echo 📋 Estado de los productos:
echo    • 2 productos con stock CRÍTICO (1 unidad)
echo    • 3 productos con stock BAJO (4 unidades, mínimo 10)
echo    • 5 productos con stock NORMAL (25 unidades)
echo.
echo 🌐 Ahora abre la aplicación y verás los toasts:
echo    • http://localhost:4200
echo.
echo 💡 Para ver los toasts:
echo    1. Ve al Dashboard (verás resumen general)
echo    2. Ve a Tablas de Productos (verás alertas individuales)
echo    3. Actualiza el stock de un producto crítico
echo.

pause