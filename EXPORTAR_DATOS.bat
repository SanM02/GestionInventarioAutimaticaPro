@echo off
chcp 65001 >nul 2>&1
title Exportar Datos para Otra PC - Inventario Ferretería
color 0B

echo.
echo ═══════════════════════════════════════════════════════════════
echo            📦 EXPORTAR DATOS PARA OTRA COMPUTADORA 📦
echo                   Inventario de Ferretería
echo ═══════════════════════════════════════════════════════════════
echo.

REM Crear carpeta de exportación
if not exist "datos_para_transferir" (
    mkdir datos_para_transferir
    echo ✅ Carpeta de exportación creada
)

echo 📅 Fecha de exportación: %date% %time%
echo.

REM Verificar que el sistema esté funcionando
echo 🔍 Verificando que el sistema esté funcionando...
docker-compose ps | findstr "Up" >nul
if errorlevel 1 (
    echo ❌ Error: El sistema no está ejecutándose
    echo 💡 Ejecuta INICIAR_INVENTARIO.bat primero
    pause
    exit /b 1
)

echo ✅ Sistema funcionando correctamente
echo.

echo 🗃️ Exportando datos de la base de datos...

REM Exportar estructura y datos completos
echo [1/6] Exportando estructura completa...
docker exec inventarioapp_distribucion-db-1 pg_dump -U inventario_user -d inventario_ferreteria -s > datos_para_transferir\01_estructura_completa.sql
if errorlevel 1 (
    echo ❌ Error al exportar estructura
    goto error
)

echo [2/6] Exportando solo datos (sin estructura)...
docker exec inventarioapp_distribucion-db-1 pg_dump -U inventario_user -d inventario_ferreteria -a > datos_para_transferir\02_solo_datos.sql
if errorlevel 1 (
    echo ❌ Error al exportar datos
    goto error
)

echo [3/6] Exportando backup completo...
docker exec inventarioapp_distribucion-db-1 pg_dump -U inventario_user -d inventario_ferreteria > datos_para_transferir\03_backup_completo.sql
if errorlevel 1 (
    echo ❌ Error al exportar backup completo
    goto error
)

echo [4/6] Exportando productos específicamente...
docker exec inventarioapp_distribucion-db-1 psql -U inventario_user -d inventario_ferreteria -c "COPY (SELECT * FROM inventario_producto) TO STDOUT WITH CSV HEADER;" > datos_para_transferir\04_productos.csv
if errorlevel 1 (
    echo ❌ Error al exportar productos CSV
    goto error
)

echo [5/6] Exportando categorías...
docker exec inventarioapp_distribucion-db-1 psql -U inventario_user -d inventario_ferreteria -c "COPY (SELECT * FROM inventario_categoria) TO STDOUT WITH CSV HEADER;" > datos_para_transferir\05_categorias.csv
if errorlevel 1 (
    echo ❌ Error al exportar categorías CSV
    goto error
)

echo [6/6] Generando resumen de datos...
docker exec inventarioapp_distribucion-db-1 psql -U inventario_user -d inventario_ferreteria -c "
SELECT 'PRODUCTOS' as tabla, COUNT(*) as cantidad FROM inventario_producto
UNION ALL
SELECT 'CATEGORIAS' as tabla, COUNT(*) as cantidad FROM inventario_categoria
UNION ALL
SELECT 'USUARIOS' as tabla, COUNT(*) as cantidad FROM auth_user
UNION ALL
SELECT 'PROVEEDORES' as tabla, COUNT(*) as cantidad FROM inventario_proveedor;
" > datos_para_transferir\06_resumen_datos.txt

echo.
echo ✅ Exportación completada exitosamente
echo.
echo 📁 Archivos creados en: datos_para_transferir\
dir datos_para_transferir\
echo.
echo 📋 Archivos generados:
echo    01_estructura_completa.sql - Solo tablas y estructura
echo    02_solo_datos.sql         - Solo datos (para BD existente)
echo    03_backup_completo.sql    - Estructura + Datos (RECOMENDADO)
echo    04_productos.csv          - Productos en formato CSV
echo    05_categorias.csv         - Categorías en formato CSV
echo    06_resumen_datos.txt      - Resumen de cantidades
echo.
echo 💡 Para transferir a otra PC:
echo    1. Copia toda la carpeta 'datos_para_transferir'
echo    2. Usa el archivo 'IMPORTAR_DATOS.bat' en la otra PC
echo.
goto fin

:error
echo ❌ Error durante la exportación
echo 💡 Verifica que el sistema esté funcionando correctamente

:fin
pause