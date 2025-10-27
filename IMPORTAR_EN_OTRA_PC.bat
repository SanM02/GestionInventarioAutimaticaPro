@echo off
chcp 65001 >nul 2>&1
title Importar Datos en Otra PC - Inventario Ferretería
color 0A

echo.
echo ═══════════════════════════════════════════════════════════════
echo        📥 IMPORTAR DATOS EN OTRA COMPUTADORA 📥
echo                   Inventario de Ferretería
echo ═══════════════════════════════════════════════════════════════
echo.
echo 🎯 Este script está configurado para la otra PC con:
echo    • Usuario BD: postgres
echo    • Contraseña: 210671
echo    • Base de datos: inventario_ferreteria
echo.

REM Verificar que existe la carpeta de datos
if not exist "datos_para_transferir" (
    echo ❌ Error: No se encontró la carpeta 'datos_para_transferir'
    echo.
    echo 💡 Instrucciones:
    echo    1. Copia la carpeta 'datos_para_transferir' desde la PC original
    echo    2. Pégala en esta carpeta: %cd%
    echo    3. Ejecuta este script nuevamente
    echo.
    pause
    exit /b 1
)

echo ✅ Carpeta de datos encontrada
echo.

REM Verificar que el sistema esté funcionando
echo 🔍 Verificando que el sistema esté funcionando...
docker-compose ps | findstr "Up" >nul
if errorlevel 1 (
    echo ❌ Error: El sistema no está ejecutándose
    echo 💡 Ejecuta tu script de inicio primero
    pause
    exit /b 1
)

echo ✅ Sistema funcionando correctamente
echo.

echo 📋 Archivos disponibles para importar:
dir /b datos_para_transferir\*.sql datos_para_transferir\*.csv 2>nul
echo.

echo ⚠️  ADVERTENCIA: Esta operación reemplazará TODOS los datos actuales
echo.
set /p confirmar="¿Estás seguro de que quieres continuar? (SI/no): "
if not "%confirmar%"=="SI" (
    echo ❌ Operación cancelada
    pause
    exit /b 1
)

echo.
echo 🗑️ Limpiando datos actuales...

REM Limpiar datos existentes (ajustado para postgres/210671)
docker exec inventarioapp_distribucion-db-1 psql -U postgres -d inventario_ferreteria -c "DELETE FROM inventario_producto; DELETE FROM inventario_categoria;" >nul 2>&1

if errorlevel 1 (
    echo ⚠️  Usando nombre de contenedor alternativo...
    docker exec cabravietnamirachamsinpeladobackend-db-1 psql -U postgres -d inventario_ferreteria -c "DELETE FROM inventario_producto; DELETE FROM inventario_categoria;" >nul 2>&1
)

echo ✅ Datos actuales eliminados
echo.

echo 📥 Importando nuevos datos...

REM Intentar importar con backup completo (ajustado para postgres)
if exist "datos_para_transferir\03_backup_completo.sql" (
    echo [1/3] Importando backup completo...
    
    REM Crear archivo temporal modificado para postgres
    powershell -command "(Get-Content 'datos_para_transferir\03_backup_completo.sql') -replace 'inventario_user', 'postgres' | Set-Content 'datos_temp_postgres.sql'"
    
    docker exec -i inventarioapp_distribucion-db-1 psql -U postgres -d inventario_ferreteria < datos_temp_postgres.sql >nul 2>&1
    
    if errorlevel 1 (
        docker exec -i cabravietnamirachamsinpeladobackend-db-1 psql -U postgres -d inventario_ferreteria < datos_temp_postgres.sql >nul 2>&1
    )
    
    del datos_temp_postgres.sql >nul 2>&1
    
    if not errorlevel 1 (
        echo ✅ Backup completo importado exitosamente
        goto verificar
    )
    echo ⚠️  Backup completo falló, intentando método alternativo...
)

REM Método alternativo: importar solo datos
if exist "datos_para_transferir\02_solo_datos.sql" (
    echo [2/3] Importando solo datos...
    
    REM Crear archivo temporal modificado para postgres
    powershell -command "(Get-Content 'datos_para_transferir\02_solo_datos.sql') -replace 'inventario_user', 'postgres' | Set-Content 'datos_temp_postgres.sql'"
    
    docker exec -i inventarioapp_distribucion-db-1 psql -U postgres -d inventario_ferreteria < datos_temp_postgres.sql >nul 2>&1
    
    if errorlevel 1 (
        docker exec -i cabravietnamirachamsinpeladobackend-db-1 psql -U postgres -d inventario_ferreteria < datos_temp_postgres.sql >nul 2>&1
    )
    
    del datos_temp_postgres.sql >nul 2>&1
    
    if not errorlevel 1 (
        echo ✅ Datos importados exitosamente
        goto verificar
    )
    echo ⚠️  Importación de datos falló, intentando método manual...
)

REM Método manual: ejecutar INSERTs directos
if exist "datos_para_transferir\inserts_manuales.sql" (
    echo [3/3] Ejecutando inserts manuales...
    docker exec -i inventarioapp_distribucion-db-1 psql -U postgres -d inventario_ferreteria < datos_para_transferir\inserts_manuales.sql >nul 2>&1
    
    if errorlevel 1 (
        docker exec -i cabravietnamirachamsinpeladobackend-db-1 psql -U postgres -d inventario_ferreteria < datos_para_transferir\inserts_manuales.sql >nul 2>&1
    )
)

:verificar
echo.
echo 🔍 Verificando importación...
docker exec inventarioapp_distribucion-db-1 psql -U postgres -d inventario_ferreteria -c "SELECT 'PRODUCTOS' as tabla, COUNT(*) as cantidad FROM inventario_producto UNION ALL SELECT 'CATEGORIAS' as tabla, COUNT(*) as cantidad FROM inventario_categoria;" 2>nul

if errorlevel 1 (
    docker exec cabravietnamirachamsinpeladobackend-db-1 psql -U postgres -d inventario_ferreteria -c "SELECT 'PRODUCTOS' as tabla, COUNT(*) as cantidad FROM inventario_producto UNION ALL SELECT 'CATEGORIAS' as tabla, COUNT(*) as cantidad FROM inventario_categoria;" 2>nul
)

echo.
echo ✅ Importación completada
echo.
echo 🌐 URLs disponibles:
echo    • Aplicación: http://localhost:4200
echo    • Admin:      http://localhost:8000/admin
echo.
echo 👤 Credenciales: admin / 123
echo    (Si no funciona, ejecuta el script para crear usuario)
echo.
pause