@echo off
chcp 65001 >nul 2>&1
title Backup Automático - Inventario Ferretería
color 0A

echo.
echo ═══════════════════════════════════════════════════════════════
echo                  🤖 BACKUP AUTOMÁTICO 🤖
echo                   Inventario de Ferretería
echo ═══════════════════════════════════════════════════════════════
echo.

REM Crear carpeta de backups automáticos si no existe
if not exist "backups\automaticos" (
    mkdir backups\automaticos
    echo ✅ Carpeta de backups automáticos creada
)

REM Configuración
set max_backups=10
set intervalo_horas=24

echo 📅 Configuración del backup automático:
echo    - Intervalo: %intervalo_horas% horas
echo    - Máximo de backups: %max_backups%
echo    - Carpeta: backups\automaticos\
echo.

:loop
    REM Generar timestamp
    for /f "tokens=1-3 delims=/ " %%a in ('date /t') do set fecha=%%c-%%b-%%a
    for /f "tokens=1-2 delims=: " %%a in ('time /t') do set hora=%%a-%%b
    set fecha=%fecha: =%
    set hora=%hora: =%
    set timestamp=%fecha%_%hora%

    echo 🔄 [%date% %time%] Iniciando backup automático...

    REM Verificar si el sistema está ejecutándose
    docker ps --filter "name=inventarioapp_distribucion_db" --format "table {{.Names}}" | findstr "inventarioapp_distribucion_db" >nul
    if not errorlevel 1 (
        REM Hacer backup
        set backup_file=backups\automaticos\auto_backup_%timestamp%.sql
        docker exec inventarioapp_distribucion_db_1 pg_dump -U postgres -d inventario_ferreteria > "!backup_file!" 2>nul
        
        if errorlevel 1 (
            docker exec inventarioapp-distribucion-db-1 pg_dump -U postgres -d inventario_ferreteria > "!backup_file!" 2>nul
        )
        
        if exist "!backup_file!" (
            for %%A in ("!backup_file!") do set size=%%~zA
            if !size! gtr 0 (
                echo ✅ [%date% %time%] Backup creado: !backup_file! (!size! bytes)
                
                REM Comprimir backup
                powershell -command "Compress-Archive -Path '!backup_file!' -DestinationPath 'backups\automaticos\auto_backup_%timestamp%.zip' -Force" >nul 2>&1
                if exist "backups\automaticos\auto_backup_%timestamp%.zip" (
                    del "!backup_file!"
                    echo ✅ [%date% %time%] Backup comprimido y archivo SQL eliminado
                )
                
                REM Limpiar backups antiguos (mantener solo los últimos)
                echo 🧹 [%date% %time%] Limpiando backups antiguos...
                for /f "skip=%max_backups% delims=" %%F in ('dir /b /o-d backups\automaticos\auto_backup_*.zip 2^>nul') do (
                    del "backups\automaticos\%%F" >nul 2>&1
                    echo 🗑️  [%date% %time%] Eliminado backup antiguo: %%F
                )
            ) else (
                echo ❌ [%date% %time%] Error: Backup vacío, eliminando archivo
                del "!backup_file!" >nul 2>&1
            )
        ) else (
            echo ❌ [%date% %time%] Error: No se pudo crear backup
        )
    ) else (
        echo ⚠️  [%date% %time%] Sistema no está ejecutándose, saltando backup
    )

    echo 💤 [%date% %time%] Esperando %intervalo_horas% horas para el próximo backup...
    echo.
    
    REM Esperar el intervalo especificado (convertir horas a segundos)
    set /a segundos=%intervalo_horas%*3600
    timeout /t %segundos% /nobreak >nul

goto loop