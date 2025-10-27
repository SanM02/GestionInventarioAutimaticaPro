@echo off
chcp 65001 >nul 2>&1
title Cargar Datos desde Excel - Inventario Ferretería
color 0D

echo.
echo ═══════════════════════════════════════════════════════════════
echo                📊 CARGAR DATOS DESDE EXCEL 📊
echo                   Inventario de Ferretería
echo ═══════════════════════════════════════════════════════════════
echo.

REM Verificar que el sistema esté ejecutándose
echo 🔍 Verificando que el sistema esté funcionando...
docker-compose ps | findstr "Up" >nul
if errorlevel 1 (
    echo ❌ Error: El sistema no está ejecutándose
    echo.
    echo 💡 Solución:
    echo    1. Ejecuta INICIAR_INVENTARIO.bat primero
    echo    2. Espera a que el sistema esté listo
    echo    3. Ejecuta este script nuevamente
    echo.
    echo Presiona cualquier tecla para salir...
    pause >nul
    exit /b 1
)

echo ✅ Sistema funcionando correctamente
echo.

REM Verificar si existe archivo Excel
echo 🔍 Buscando archivos Excel (.xlsx, .xls)...
dir *.xlsx *.xls >nul 2>&1
if errorlevel 1 (
    echo ❌ No se encontraron archivos Excel en esta carpeta
    echo.
    echo 💡 Instrucciones:
    echo    1. Copia tu archivo Excel (.xlsx o .xls) a esta carpeta:
    echo       %cd%
    echo    2. Ejecuta este script nuevamente
    echo.
    echo 📁 Archivos actualmente en la carpeta:
    dir /b *.* | findstr /v ".bat .py .md .yml .txt .log"
    echo.
    echo Presiona cualquier tecla para salir...
    pause >nul
    exit /b 1
)

echo ✅ Archivos Excel encontrados:
dir /b *.xlsx *.xls 2>nul
echo.

REM Instalar dependencias de Python si es necesario
echo 🔧 Verificando dependencias de Python...
python -c "import pandas, psycopg2" >nul 2>&1
if errorlevel 1 (
    echo ⚠️  Instalando dependencias necesarias...
    pip install pandas psycopg2-binary openpyxl xlrd
    if errorlevel 1 (
        echo ❌ Error al instalar dependencias
        echo.
        echo 💡 Soluciones:
        echo    1. Asegúrate de tener Python instalado
        echo    2. Ejecuta como administrador
        echo    3. Verifica tu conexión a internet
        echo.
        echo Presiona cualquier tecla para salir...
        pause >nul
        exit /b 1
    )
)

echo ✅ Dependencias verificadas
echo.

REM Ejecutar script de carga
echo 🚀 Iniciando carga de datos...
echo.
python cargar_excel.py

if errorlevel 1 (
    echo.
    echo ❌ Error durante la carga de datos
    echo.
    echo 💡 Posibles soluciones:
    echo    1. Verifica que el archivo Excel esté bien formateado
    echo    2. Asegúrate de que el sistema esté ejecutándose
    echo    3. Revisa que las columnas tengan datos válidos
    echo.
) else (
    echo.
    echo ✅ ¡Datos cargados exitosamente!
    echo.
    echo 🌐 URLs para verificar los datos:
    echo    • Aplicación: http://localhost:4200
    echo    • Admin:      http://localhost:8000/admin
    echo.
    echo 💡 Credenciales de administrador:
    echo    • Usuario: admin
    echo    • Contraseña: 123
    echo.
)

echo.
echo Presiona cualquier tecla para salir...
pause >nul