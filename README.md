# SISTEMA DE INVENTARIO - FERRETERIA CABRA
## Manual de Usuario

### OPCIONES PARA INICIAR LA APLICACIÓN

Tienes **3 opciones** para ejecutar el sistema:

#### 1. **abrir_aplicacion_hibrida.bat** (RECOMENDADO)
- ✅ **Más rápido y estable**
- ✅ Frontend Angular ejecutándose localmente
- ✅ Backend y Base de datos en Docker
- ✅ Se abre automáticamente en el navegador
- 🌐 **URL**: http://localhost:4200

#### 2. **abrir_aplicacion.bat** (Versión completa Docker)
- ⚠️ Todo ejecutándose en Docker
- ⚠️ Puede tener problemas de conectividad del contenedor Angular
- 🌐 **URL**: http://localhost:4200 (si funciona)

#### 3. **menu_instalacion.bat**
- 📋 Menú principal con todas las opciones
- 🔧 Incluye opciones de instalación de dependencias

---

### PARA DETENER LA APLICACIÓN

#### Si usaste **abrir_aplicacion_hibrida.bat**:
- Ejecuta: `detener_aplicacion_completa.bat`
- O cierra la ventana de comandos donde está corriendo Angular

#### Si usaste **abrir_aplicacion.bat**:
- Ejecuta: `detener_aplicacion.bat`

---

### ACCESOS DISPONIBLES

Una vez iniciada la aplicación:

| Servicio | URL | Descripción |
|----------|-----|-------------|
| **Aplicación Principal** | http://localhost:4200 | Frontend de usuario |
| **API Backend** | http://localhost:8000 | API REST |
| **Admin Django** | http://localhost:8000/admin | Panel administrativo |

---

### CREDENCIALES DE ACCESO

**Usuario Admin Django:**
- Usuario: admin
- Contraseña: 123

**Base de datos PostgreSQL:**
- Host: localhost
- Puerto: 5432
- Base de datos: inventario_ferreteria
- Usuario: inventario_user
- Contraseña: inventario_password

---

### SOLUCIÓN DE PROBLEMAS

#### Si Angular no carga (ERR_EMPTY_RESPONSE):
1. Usa `abrir_aplicacion_hibrida.bat` en lugar de `abrir_aplicacion.bat`
2. Verifica que Docker Desktop esté corriendo
3. Reinicia Docker Desktop si es necesario

#### Si el backend no responde:
1. Ejecuta `detener_aplicacion_completa.bat`
2. Reinicia Docker Desktop
3. Vuelve a ejecutar `abrir_aplicacion_hibrida.bat`

#### Si hay conflictos de puertos:
- Puerto 4200: Cierra cualquier otra aplicación Angular/Node.js
- Puerto 8000: Cierra cualquier otra aplicación Django/Python
- Puerto 5432: Cierra cualquier otra instancia de PostgreSQL

---

### DISTRIBUCIÓN A OTRAS COMPUTADORAS

Para usar este sistema en otra computadora:
1. Copia toda la carpeta `InventarioApp_Distribucion`
2. Instala Docker Desktop en la nueva computadora
3. Ejecuta `menu_instalacion.bat` para instalar Node.js si es necesario
4. Usa `abrir_aplicacion_hibrida.bat` para iniciar

---

### ESTRUCTURA DEL PROYECTO

```
InventarioApp_Distribucion/
├── frontend/                     # Código Angular
├── backend/                     # Código Django
├── docker-compose.yml           # Configuración Docker
├── abrir_aplicacion_hibrida.bat # ⭐ INICIAR (RECOMENDADO)
├── abrir_aplicacion.bat         # Iniciar completo en Docker
├── detener_aplicacion_completa.bat # ⭐ DETENER (RECOMENDADO)
├── detener_aplicacion.bat       # Detener Docker solamente
├── menu_instalacion.bat         # Menú principal
└── README.md                    # Este archivo
```

---

**¡Sistema listo para usar!** 🚀

Para empezar, simplemente ejecuta **`abrir_aplicacion_hibrida.bat`**