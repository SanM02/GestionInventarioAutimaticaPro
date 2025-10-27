@echo off
chcp 65001 >nul 2>&1
title Limpiar Tokens y Hacer Login Fresco
color 0B

echo.
echo ═══════════════════════════════════════════════════════════════
echo              🧹 LIMPIEZA COMPLETA DE TOKENS 🧹
echo ═══════════════════════════════════════════════════════════════
echo.

echo 🔧 Problema detectado y solucionado:
echo    ❌ Error 500: Configuración JWT tenía parámetros conflictivos
echo    ✅ Configuración JWT simplificada y corregida
echo    ✅ Backend reiniciado exitosamente
echo.

echo 🌐 Abriendo aplicación para limpiar localStorage...
start http://localhost:4200

echo.
echo 📋 INSTRUCCIONES PARA LIMPIEZA MANUAL:
echo.
echo 1️⃣  En el navegador, presiona F12 (Herramientas de desarrollador)
echo 2️⃣  Ve a la pestaña "Application" o "Aplicación"
echo 3️⃣  En el menú izquierdo, busca "Local Storage"
echo 4️⃣  Haz clic en "http://localhost:4200"
echo 5️⃣  ELIMINA estos elementos:
echo      • token
echo      • access_token  
echo      • refresh_token
echo      • username
echo 6️⃣  Recarga la página (F5 o Ctrl+R)
echo 7️⃣  Haz login de nuevo con: admin / 123
echo.

echo 🚀 ALTERNATIVA RÁPIDA:
echo    • Presiona Ctrl+Shift+Del
echo    • Selecciona "Datos de sitios web" o "Cookies y datos de sitio"
echo    • Elimina datos de "localhost"
echo    • Recarga la página
echo.

echo ⚡ Después de la limpieza:
echo    ✅ Los tokens durarán 30 días
echo    ✅ Se renovarán automáticamente
echo    ✅ Ya no tendrás errores 401 ni 500
echo.

pause