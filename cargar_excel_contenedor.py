#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Script para cargar datos desde Excel al sistema de inventario (VERSIÓN CONTENEDOR)
"""

import pandas as pd
import psycopg2
from psycopg2.extras import RealDictCursor
import sys
import os
from datetime import datetime
import re

# Configuración de la base de datos (desde variables de entorno del contenedor)
DB_CONFIG = {
    'host': 'db',  # Nombre del servicio en docker-compose
    'port': 5432,
    'database': 'inventario_ferreteria',
    'user': 'inventario_user',
    'password': '123456789'
}

def limpiar_texto(texto):
    """Limpia y formatea texto para la base de datos"""
    if pd.isna(texto) or texto == '':
        return None
    return str(texto).strip()

def limpiar_precio(precio):
    """Limpia y convierte precio a decimal"""
    if pd.isna(precio) or precio == '':
        return 0.00
    
    # Si es string, remover caracteres no numéricos excepto punto y coma
    if isinstance(precio, str):
        precio = re.sub(r'[^\d.,]', '', precio)
        precio = precio.replace(',', '.')
    
    try:
        return float(precio)
    except:
        return 0.00

def limpiar_entero(valor):
    """Limpia y convierte a entero"""
    if pd.isna(valor) or valor == '':
        return 0
    
    try:
        return int(float(valor))
    except:
        return 0

def generar_codigo_unico(nombre, codigo_sugerido, conn):
    """Genera un código único basado en el código sugerido o nombre del producto"""
    # Si hay código sugerido, usarlo como base
    if codigo_sugerido and pd.notna(codigo_sugerido):
        codigo_base = str(codigo_sugerido).strip().upper()
    else:
        # Tomar las primeras letras del nombre
        codigo_base = ''.join([c.upper() for c in nombre if c.isalpha()])[:6]
        
        # Si el código base es muy corto, usar las primeras 6 letras
        if len(codigo_base) < 3:
            codigo_base = nombre.upper().replace(' ', '')[:6]
    
    # Verificar si el código ya existe
    cursor = conn.cursor()
    contador = 1
    codigo = codigo_base
    
    while True:
        cursor.execute("SELECT id FROM inventario_producto WHERE codigo = %s", (codigo,))
        if cursor.fetchone() is None:
            break
        codigo = f"{codigo_base}{contador:03d}"
        contador += 1
    
    cursor.close()
    return codigo

def obtener_o_crear_categoria(nombre_categoria, conn):
    """Obtiene o crea una categoría"""
    if not nombre_categoria:
        nombre_categoria = "General"
    
    cursor = conn.cursor(cursor_factory=RealDictCursor)
    
    # Buscar categoría existente
    cursor.execute("SELECT id FROM inventario_categoria WHERE LOWER(nombre) = LOWER(%s)", (nombre_categoria,))
    resultado = cursor.fetchone()
    
    if resultado:
        categoria_id = resultado['id']
    else:
        # Crear nueva categoría
        cursor.execute("""
            INSERT INTO inventario_categoria (nombre)
            VALUES (%s)
            RETURNING id
        """, (nombre_categoria,))
        categoria_id = cursor.fetchone()['id']
        conn.commit()
        print(f"✅ Categoría creada: {nombre_categoria}")
    
    cursor.close()
    return categoria_id

def cargar_productos_desde_excel(archivo_excel):
    """Carga productos desde archivo Excel"""
    print(f"📂 Leyendo archivo: {archivo_excel}")
    
    # Leer Excel
    try:
        df = pd.read_excel(archivo_excel)
        print(f"📊 Archivo leído: {len(df)} filas encontradas")
    except Exception as e:
        print(f"❌ Error al leer Excel: {e}")
        return False
    
    # Mostrar columnas disponibles
    print("📋 Columnas encontradas:")
    for i, col in enumerate(df.columns):
        print(f"   {i+1}. {col}")
    
    # Conectar a la base de datos
    try:
        conn = psycopg2.connect(**DB_CONFIG)
        print("✅ Conectado a la base de datos")
    except Exception as e:
        print(f"❌ Error de conexión: {e}")
        return False
    
    productos_insertados = 0
    productos_fallidos = 0
    
    for index, fila in df.iterrows():
        try:
            # Mapear columnas específicas del Excel "Inventario_Repuestos.xlsx"
            codigo_sugerido = limpiar_texto(fila.get('Código'))
            nombre = limpiar_texto(fila.get('Nombre del repuesto'))
            categoria = limpiar_texto(fila.get('Categoría')) or "General"
            marca = limpiar_texto(fila.get('Marca')) or "Sin marca"
            modelo_compatible = limpiar_texto(fila.get('Modelo compatible'))
            descripcion = limpiar_texto(fila.get('Descripción')) or nombre
            stock_actual = limpiar_entero(fila.get('Stock actual'))
            stock_minimo = limpiar_entero(fila.get('Stock mínimo')) or 5
            precio_costo = limpiar_precio(fila.get('Precio de costo'))
            precio_venta = limpiar_precio(fila.get('Precio de venta'))
            proveedor = limpiar_texto(fila.get('Proveedor')) or "No especificado"
            ubicacion_fisica = limpiar_texto(fila.get('Ubicación física'))
            observaciones = limpiar_texto(fila.get('Observaciones'))
            
            # Validar datos mínimos
            if not nombre or nombre.strip() == '':
                print(f"⚠️  Fila {index+2}: Sin nombre de producto, saltando...")
                productos_fallidos += 1
                continue
            
            # Generar código único
            codigo = generar_codigo_unico(nombre, codigo_sugerido, conn)
            
            # Obtener o crear categoría
            categoria_id = obtener_o_crear_categoria(categoria, conn)
            
            # Insertar producto
            cursor = conn.cursor()
            cursor.execute("""
                INSERT INTO inventario_producto (
                    codigo, nombre, descripcion, marca, unidad_medida,
                    stock_disponible, precio_unitario, impuesto, descuento,
                    fecha_actualizacion, categoria_id, stock_minimo,
                    modelo_compatible, ubicacion_fisica, precio_costo, 
                    activo, proveedor_texto
                ) VALUES (
                    %s, %s, %s, %s, %s,
                    %s, %s, %s, %s,
                    %s, %s, %s,
                    %s, %s, %s,
                    %s, %s
                )
            """, (
                codigo,                           # codigo
                nombre,                           # nombre
                f"{descripcion}. {observaciones}" if observaciones else descripcion,  # descripcion
                marca,                            # marca
                'UND',                           # unidad_medida
                stock_actual,                    # stock_disponible
                precio_venta,                    # precio_unitario
                0.00,                            # impuesto
                0.00,                            # descuento
                datetime.now(),                  # fecha_actualizacion
                categoria_id,                    # categoria_id
                stock_minimo,                   # stock_minimo
                modelo_compatible,              # modelo_compatible
                ubicacion_fisica,               # ubicacion_fisica
                precio_costo,                   # precio_costo
                True,                           # activo
                proveedor                       # proveedor_texto
            ))
            
            conn.commit()
            cursor.close()
            
            productos_insertados += 1
            print(f"✅ {productos_insertados:2d}. {codigo} - {nombre} - ${precio_venta}")
            
        except Exception as e:
            productos_fallidos += 1
            print(f"❌ Error en fila {index+2} ({nombre if 'nombre' in locals() else 'Sin nombre'}): {e}")
            conn.rollback()
            continue
    
    conn.close()
    
    print(f"\n🎉 Proceso completado:")
    print(f"   ✅ Productos insertados: {productos_insertados}")
    print(f"   ❌ Productos fallidos: {productos_fallidos}")
    print(f"   📊 Total procesado: {productos_insertados + productos_fallidos}")
    
    return productos_insertados > 0

if __name__ == "__main__":
    archivo = "Inventario_Repuestos.xlsx"
    
    if not os.path.exists(archivo):
        print(f"❌ No se encontró el archivo: {archivo}")
        sys.exit(1)
    
    print(f"🚀 Iniciando carga de datos desde: {archivo}")
    exito = cargar_productos_desde_excel(archivo)
    
    if exito:
        print("\n🎊 ¡Datos cargados exitosamente!")
        print("🌐 Puedes ver los productos en: http://localhost:4200")
        print("🔧 Panel de administración: http://localhost:8000/admin")
        print("👤 Usuario: admin | Contraseña: 123")
    else:
        print("\n❌ No se pudieron cargar los datos")