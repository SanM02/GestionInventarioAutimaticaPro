@echo off
chcp 65001 >nul 2>&1
title Abrir Inventario - Acceso Rápido
color 0B

echo.
echo ═══════════════════════════════════════════════════════════════
echo                🚀 ACCESO RÁPIDO - INVENTARIO 🚀
echo ═══════════════════════════════════════════════════════════════
echo.

echo 🌐 Abriendo aplicación en el navegador...
start http://localhost:4200

echo.
echo ✅ Aplicación abierta en: http://localhost:4200
echo.
echo 👤 Credenciales de acceso:
echo    • Usuario:    admin
echo    • Contraseña: 123
echo.
echo 🔗 URLs adicionales:
echo    • Panel Admin: http://localhost:8000/admin
echo    • API REST:    http://localhost:8000/api/
echo.
echo 💡 Si no carga la página:
echo    • Ejecuta primero: INICIAR_INVENTARIO.bat
echo    • Si hay problemas de login: SOLUCIONAR_LOGIN.bat
echo.

timeout /t 3 /nobreak >nul
exit