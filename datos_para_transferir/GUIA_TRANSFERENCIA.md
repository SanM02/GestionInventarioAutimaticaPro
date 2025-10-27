# 📦 GUÍA COMPLETA PARA TRANSFERIR A OTRA COMPUTADORA

## 🎯 CONFIGURACIÓN DE LA OTRA PC
- **Usuario de BD:** postgres
- **Contraseña:** 210671
- **Base de datos:** inventario_ferreteria

---

## 📁 ARCHIVOS PARA COPIAR A LA OTRA PC

### ✅ **CARPETA COMPLETA: `datos_para_transferir`**
Esta carpeta contiene:

1. **`03_backup_completo.sql`** - Backup completo con estructura y datos
2. **`datos_transferencia.sql`** - Archivo optimizado con INSERT statements
3. **`datos_backup.json`** - Respaldo en formato JSON universal
4. **`04_productos.csv`** - 24 productos en formato CSV
5. **`05_categorias.csv`** - 8 categorías en formato CSV
6. **`IMPORTAR_EN_OTRA_PC.bat`** - Script de importación automática

---

## 🚀 INSTRUCCIONES PASO A PASO

### **PASO 1: Preparar archivos**
1. Copia la carpeta completa `datos_para_transferir`
2. Llévala a la otra computadora
3. Colócala en la carpeta donde está tu aplicación

### **PASO 2: En la otra computadora**
1. Asegúrate de que el sistema esté funcionando
2. Ejecuta: **`IMPORTAR_EN_OTRA_PC.bat`**
3. El script detectará automáticamente las credenciales correctas

### **PASO 3: Verificar**
- Ve a http://localhost:4200
- Deberías ver **24 productos** organizados en **8 categorías**

---

## 📊 DATOS QUE SE TRANSFERIRÁN

### **Productos (24 items):**
- TUERCA 22-1,5*32MM ALTO - $12,000
- PRISIONERO DELANTERO MB 1313/1318 - $24,000
- BENDIX BZM MB - $75,000
- AUTOMATICO ZM 12V MB - $180,000
- Y 20 productos más...

### **Categorías (8 items):**
- MASA
- PARTE ELECTRICA
- FRENO
- MOTOR
- General
- REPARO SIN FIN
- DIFERENCIAL
- EMBRAGUE

---

## 🔧 MÉTODOS DE IMPORTACIÓN DISPONIBLES

### **Método 1: Automático (RECOMENDADO)**
```batch
IMPORTAR_EN_OTRA_PC.bat
```

### **Método 2: Manual con SQL**
```sql
-- Ejecutar en PostgreSQL:
psql -U postgres -d inventario_ferreteria -f datos_transferencia.sql
```

### **Método 3: Usando backup completo**
```sql
-- Restaurar backup completo:
psql -U postgres -d inventario_ferreteria < 03_backup_completo.sql
```

---

## 🆘 SOLUCIÓN DE PROBLEMAS

### **Si no aparecen los datos:**
1. Verificar que el sistema esté funcionando
2. Verificar credenciales: postgres/210671
3. Ejecutar manualmente: `datos_transferencia.sql`

### **Si hay errores de conexión:**
```batch
# Verificar contenedores:
docker-compose ps

# Verificar base de datos:
docker exec -it [nombre-contenedor] psql -U postgres -d inventario_ferreteria
```

### **Para crear usuario admin:**
```python
# Ejecutar en el contenedor backend:
python manage.py shell -c "
from django.contrib.auth.models import User
User.objects.create_superuser('admin', 'admin@example.com', '123')
"
```

---

## ✅ VERIFICACIÓN FINAL

Después de importar, verifica:
- [ ] 24 productos visibles en http://localhost:4200
- [ ] 8 categorías creadas
- [ ] Precios correctos
- [ ] Descripciones completas
- [ ] Usuario admin funciona (admin/123)

---

## 📞 COMANDOS ÚTILES PARA LA OTRA PC

```batch
# Verificar datos importados:
docker exec [contenedor-db] psql -U postgres -d inventario_ferreteria -c "
SELECT COUNT(*) as productos FROM inventario_producto;
SELECT COUNT(*) as categorias FROM inventario_categoria;
"

# Ver productos:
docker exec [contenedor-db] psql -U postgres -d inventario_ferreteria -c "
SELECT codigo, nombre, precio_unitario FROM inventario_producto LIMIT 5;
"
```

---

**📅 GENERADO:** 2 de octubre de 2025  
**💾 DATOS:** 24 productos, 8 categorías  
**🎯 DESTINO:** PC con postgres/210671