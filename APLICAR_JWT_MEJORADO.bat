@echo off
chcp 65001 >nul 2>&1
title Aplicar Nuevas Configuraciones JWT
color 0B

echo.
echo ═══════════════════════════════════════════════════════════════
echo              🔄 APLICAR CONFIGURACIONES JWT 🔄
echo ═══════════════════════════════════════════════════════════════
echo.

echo 🚀 Cambios aplicados:
echo    ✅ Token de acceso: 30 días (antes: 8 horas)
echo    ✅ Token de refresco: 90 días (antes: 7 días)
echo    ✅ Auto-renovación activada
echo    ✅ Interceptor mejorado para manejar tokens
echo.

echo 🔄 Reiniciando contenedores para aplicar cambios...
echo.

echo 📦 Deteniendo contenedores...
docker-compose down

echo.
echo 📦 Reconstruyendo y iniciando contenedores...
docker-compose up -d --build

echo.
echo ⏳ Esperando que los servicios estén listos...
timeout /t 10 /nobreak >nul

echo.
echo 🌐 Verificando estado de los contenedores...
docker-compose ps

echo.
echo ✅ Configuraciones aplicadas exitosamente!
echo.
echo 🎯 Ahora los tokens durarán mucho más tiempo:
echo    • Token de acceso: 30 días
echo    • Se renovará automáticamente cuando expire
echo    • No necesitarás hacer login constantemente
echo.
echo 🔗 Abre la aplicación: http://localhost:4200
echo 👤 Credenciales: admin / 123
echo.
echo 💡 Si aún tienes problemas:
echo    • Limpia el navegador (Ctrl+Shift+Del)
echo    • O ejecuta: SOLUCIONAR_LOGIN.bat
echo.

pause