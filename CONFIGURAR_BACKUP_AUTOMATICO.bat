@echo off
chcp 65001 >nul 2>&1
title Configurar Backup Automático en Windows
color 0B

echo.
echo ═══════════════════════════════════════════════════════════════
echo            🤖 CONFIGURAR BACKUP AUTOMÁTICO 🤖
echo ═══════════════════════════════════════════════════════════════
echo.

echo 🛠️ Este script configurará backups automáticos que se ejecuten
echo    sin que tengas que hacer nada. Los backups se harán:
echo.
echo    ⏰ Cada 6 horas automáticamente
echo    💾 Se guardan comprimidos
echo    🧹 Se mantienen solo los últimos 20
echo    🚀 Funciona aunque no estés en la PC
echo.

set "script_path=%~dp0"
set "task_name=InventarioBackupAutomatico"

echo 📋 Verificando si ya existe una tarea programada...
schtasks /query /tn "%task_name%" >nul 2>&1
if not errorlevel 1 (
    echo ⚠️ Ya existe una tarea de backup automático.
    echo.
    echo ¿Quieres reemplazarla? (S/N)
    set /p respuesta="> "
    if /i not "%respuesta%"=="S" (
        echo ℹ️ Operación cancelada.
        pause
        exit /b 0
    )
    echo 🗑️ Eliminando tarea existente...
    schtasks /delete /tn "%task_name%" /f >nul 2>&1
)

echo 📝 Creando nueva tarea programada...

REM Crear el script de backup mejorado
echo @echo off > "%script_path%backup_scheduler.bat"
echo chcp 65001 ^>nul 2^>^&1 >> "%script_path%backup_scheduler.bat"
echo cd /d "%script_path%" >> "%script_path%backup_scheduler.bat"
echo. >> "%script_path%backup_scheduler.bat"
echo REM Verificar si Docker está ejecutándose >> "%script_path%backup_scheduler.bat"
echo docker ps --filter "name=inventarioapp_distribucion-db" --format "table {{.Names}}" ^| findstr "inventarioapp_distribucion-db" ^>nul >> "%script_path%backup_scheduler.bat"
echo if errorlevel 1 goto :skip_backup >> "%script_path%backup_scheduler.bat"
echo. >> "%script_path%backup_scheduler.bat"
echo REM Crear carpeta si no existe >> "%script_path%backup_scheduler.bat"
echo if not exist "backups\automaticos" mkdir "backups\automaticos" >> "%script_path%backup_scheduler.bat"
echo. >> "%script_path%backup_scheduler.bat"
echo REM Generar timestamp >> "%script_path%backup_scheduler.bat"
echo for /f "tokens=1-6 delims=/:. " %%%%a in ('echo %%date%% %%time%%') do set timestamp=%%%%c-%%%%b-%%%%a_%%%%d-%%%%e >> "%script_path%backup_scheduler.bat"
echo. >> "%script_path%backup_scheduler.bat"
echo REM Hacer backup >> "%script_path%backup_scheduler.bat"
echo set backup_file=backups\automaticos\auto_backup_%%timestamp%%.sql >> "%script_path%backup_scheduler.bat"
echo docker exec inventarioapp_distribucion-db-1 pg_dump -U inventario_user -d inventario_ferreteria ^> "%%backup_file%%" >> "%script_path%backup_scheduler.bat"
echo. >> "%script_path%backup_scheduler.bat"
echo REM Comprimir y limpiar >> "%script_path%backup_scheduler.bat"
echo if exist "%%backup_file%%" ( >> "%script_path%backup_scheduler.bat"
echo     powershell -command "Compress-Archive -Path '%%backup_file%%' -DestinationPath 'backups\automaticos\auto_backup_%%timestamp%%.zip' -Force" >> "%script_path%backup_scheduler.bat"
echo     del "%%backup_file%%" >> "%script_path%backup_scheduler.bat"
echo     REM Mantener solo los últimos 20 backups >> "%script_path%backup_scheduler.bat"
echo     for /f "skip=20 delims=" %%%%F in ('dir /b /o-d backups\automaticos\auto_backup_*.zip 2^^^>nul') do del "backups\automaticos\%%%%F" >> "%script_path%backup_scheduler.bat"
echo ) >> "%script_path%backup_scheduler.bat"
echo. >> "%script_path%backup_scheduler.bat"
echo :skip_backup >> "%script_path%backup_scheduler.bat"
echo exit /b 0 >> "%script_path%backup_scheduler.bat"

REM Crear la tarea programada (cada 6 horas)
schtasks /create /tn "%task_name%" /tr "\"%script_path%backup_scheduler.bat\"" /sc hourly /mo 6 /ru "SYSTEM" /f >nul 2>&1

if errorlevel 1 (
    echo ❌ Error al crear la tarea programada.
    echo 💡 Intenta ejecutar este script como Administrador.
    pause
    exit /b 1
)

echo ✅ ¡Backup automático configurado exitosamente!
echo.
echo 📋 Detalles de la configuración:
echo    • Nombre de tarea: %task_name%
echo    • Frecuencia: Cada 6 horas
echo    • Ubicación: backups\automaticos\
echo    • Formato: Archivos .zip comprimidos
echo    • Retención: Últimos 20 backups
echo    • Usuario: SYSTEM (se ejecuta siempre)
echo.
echo 🎯 Para gestionar la tarea:
echo    • Ver estado: schtasks /query /tn "%task_name%"
echo    • Eliminar: schtasks /delete /tn "%task_name%" /f
echo    • Ejecutar ahora: schtasks /run /tn "%task_name%"
echo.
echo 🚀 El primer backup se ejecutará en las próximas 6 horas
echo    o puedes ejecutar manualmente: EXPORTAR_DATOS.bat
echo.

pause