@echo off
chcp 65001 >nul 2>&1
title Solucionar Problema de Login - Inventario Ferretería
color 0E

echo.
echo ═══════════════════════════════════════════════════════════════
echo                🔧 SOLUCIONAR PROBLEMA DE LOGIN 🔧
echo                   Inventario de Ferretería
echo ═══════════════════════════════════════════════════════════════
echo.

echo 🔍 Problema detectado: Token JWT inválido o expirado
echo.
echo 💡 Soluciones disponibles:
echo.
echo [1] Limpiar datos del navegador (RECOMENDADO)
echo [2] Crear nuevo usuario administrador
echo [3] Verificar estado del sistema
echo [4] Acceder directamente al panel de Django
echo.

set /p opcion="Selecciona una opción (1-4): "

if "%opcion%"=="1" goto limpiar_navegador
if "%opcion%"=="2" goto crear_usuario
if "%opcion%"=="3" goto verificar_sistema
if "%opcion%"=="4" goto panel_django

echo ❌ Opción inválida
goto fin

:limpiar_navegador
echo.
echo 🧹 INSTRUCCIONES PARA LIMPIAR EL NAVEGADOR:
echo.
echo Chrome/Edge:
echo   1. Presiona F12 (abrir herramientas de desarrollador)
echo   2. Ve a la pestaña "Application" o "Aplicación"
echo   3. En el menú izquierdo, busca "Local Storage"
echo   4. Haz clic en "http://localhost:4200"
echo   5. Elimina todas las entradas (especialmente 'token' y 'user')
echo   6. Cierra las herramientas y recarga la página (F5)
echo.
echo Firefox:
echo   1. Presiona F12
echo   2. Ve a "Storage" o "Almacenamiento"
echo   3. Busca "Local Storage" → "http://localhost:4200"
echo   4. Elimina todo el contenido
echo   5. Recarga la página
echo.
echo ✅ Después de limpiar:
echo   • Ve a: http://localhost:4200
echo   • Inicia sesión con: admin / 123
echo.
goto fin

:crear_usuario
echo.
echo 👤 Creando nuevo usuario administrador...
echo.
docker exec -it inventarioapp_distribucion-backend-1 python manage.py shell -c "
from django.contrib.auth.models import User
import sys

# Eliminar usuario existente si hay problemas
try:
    User.objects.filter(username='admin').delete()
    print('✅ Usuario admin anterior eliminado')
except:
    pass

# Crear nuevo usuario
try:
    user = User.objects.create_superuser('admin', 'admin@example.com', '123')
    print('✅ Nuevo usuario admin creado exitosamente')
    print('👤 Usuario: admin')
    print('🔑 Contraseña: 123')
except Exception as e:
    print(f'❌ Error: {e}')
"
echo.
echo ✅ Usuario recreado. Ahora puedes:
echo   1. Limpiar el navegador (opción 1 de este menú)
echo   2. Ir a http://localhost:4200
echo   3. Iniciar sesión con: admin / 123
echo.
goto fin

:verificar_sistema
echo.
echo 🔍 Verificando estado del sistema...
echo.
docker-compose ps
echo.
echo 🌐 URLs disponibles:
echo   • Aplicación: http://localhost:4200
echo   • API: http://localhost:8000/api/
echo   • Admin Django: http://localhost:8000/admin
echo.
echo 📊 Verificando datos:
docker exec inventarioapp_distribucion-db-1 psql -U inventario_user -d inventario_ferreteria -c "SELECT COUNT(*) as productos FROM inventario_producto; SELECT COUNT(*) as usuarios FROM auth_user;"
echo.
goto fin

:panel_django
echo.
echo 🔧 Accediendo al panel de administración de Django...
echo.
echo 1. Ve a: http://localhost:8000/admin
echo 2. Inicia sesión con:
echo    • Usuario: admin
echo    • Contraseña: 123
echo.
echo 💡 Desde ahí puedes:
echo   • Ver todos los productos
echo   • Gestionar usuarios
echo   • Verificar que todo funciona
echo.
start http://localhost:8000/admin
echo.
goto fin

:fin
echo.
echo 💡 CONSEJOS PARA EVITAR ESTE PROBLEMA:
echo   • Si cambias de navegador, siempre limpia el localStorage
echo   • Si el sistema se reinicia, puede que necesites limpiar tokens
echo   • Usa siempre las mismas credenciales: admin / 123
echo.
echo 🆘 Si el problema persiste:
echo   1. Ejecuta INICIO_GARANTIZADO.bat
echo   2. Luego ejecuta este script nuevamente
echo.
pause