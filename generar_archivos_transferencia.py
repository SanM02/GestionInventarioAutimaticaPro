#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Script para crear archivos SQL de migración de datos
Genera archivos compatibles para transferir entre diferentes sistemas
"""

import psycopg2
from psycopg2.extras import RealDictCursor
import json
import csv
from datetime import datetime
import os

# Configuración de la base de datos
DB_CONFIG = {
    'host': 'db',
    'port': 5432,
    'database': 'inventario_ferreteria',
    'user': 'inventario_user',
    'password': '123456789'
}

def crear_sql_insercion():
    """Crea archivo SQL con INSERT statements para fácil transferencia"""
    
    try:
        conn = psycopg2.connect(**DB_CONFIG)
        cursor = conn.cursor(cursor_factory=RealDictCursor)
        
        with open('/app/datos_transferencia.sql', 'w', encoding='utf-8') as f:
            f.write("-- Archivo de transferencia de datos - Inventario Ferretería\n")
            f.write(f"-- Generado el: {datetime.now()}\n")
            f.write("-- INSTRUCCIONES: Ejecutar este archivo en la base de datos de destino\n\n")
            
            # Limpiar datos existentes
            f.write("-- Limpiar datos existentes\n")
            f.write("DELETE FROM inventario_producto;\n")
            f.write("DELETE FROM inventario_categoria;\n\n")
            
            # Reiniciar secuencias
            f.write("-- Reiniciar secuencias\n")
            f.write("ALTER SEQUENCE inventario_categoria_id_seq RESTART WITH 1;\n")
            f.write("ALTER SEQUENCE inventario_producto_id_seq RESTART WITH 1;\n\n")
            
            # Exportar categorías
            f.write("-- Insertar categorías\n")
            cursor.execute("SELECT * FROM inventario_categoria ORDER BY id")
            for row in cursor.fetchall():
                f.write(f"INSERT INTO inventario_categoria (nombre) VALUES ('{row['nombre']}');\n")
            f.write("\n")
            
            # Exportar productos
            f.write("-- Insertar productos\n")
            cursor.execute("""
                SELECT p.*, c.nombre as categoria_nombre 
                FROM inventario_producto p 
                JOIN inventario_categoria c ON p.categoria_id = c.id 
                ORDER BY p.id
            """)
            
            for row in cursor.fetchall():
                # Limpiar valores para SQL
                codigo = row['codigo'].replace("'", "''") if row['codigo'] else ''
                nombre = row['nombre'].replace("'", "''") if row['nombre'] else ''
                descripcion = row['descripcion'].replace("'", "''") if row['descripcion'] else ''
                marca = row['marca'].replace("'", "''") if row['marca'] else ''
                categoria_nombre = row['categoria_nombre'].replace("'", "''")
                
                f.write(f"""INSERT INTO inventario_producto (
    codigo, nombre, descripcion, marca, unidad_medida,
    stock_disponible, precio_unitario, impuesto, descuento,
    fecha_actualizacion, categoria_id, stock_minimo,
    modelo_compatible, ubicacion_fisica, precio_costo,
    activo, proveedor_texto
) VALUES (
    '{codigo}', '{nombre}', '{descripcion}', '{marca}', '{row['unidad_medida'] or 'UND'}',
    {row['stock_disponible']}, {row['precio_unitario']}, {row['impuesto']}, {row['descuento']},
    NOW(), (SELECT id FROM inventario_categoria WHERE nombre = '{categoria_nombre}'), {row['stock_minimo']},
    '{row['modelo_compatible'] or ''}', '{row['ubicacion_fisica'] or ''}', {row['precio_costo']},
    {str(row['activo']).lower()}, '{row['proveedor_texto'] or ''}'
);
""")
            
            f.write("\n-- Datos transferidos exitosamente\n")
            f.write(f"-- Total de productos: {cursor.rowcount}\n")
            
        cursor.close()
        conn.close()
        
        print("✅ Archivo SQL de transferencia creado: datos_transferencia.sql")
        return True
        
    except Exception as e:
        print(f"❌ Error creando archivo SQL: {e}")
        return False

def crear_json_backup():
    """Crea backup en formato JSON para máxima compatibilidad"""
    
    try:
        conn = psycopg2.connect(**DB_CONFIG)
        cursor = conn.cursor(cursor_factory=RealDictCursor)
        
        backup_data = {
            'timestamp': datetime.now().isoformat(),
            'version': '1.0',
            'categorias': [],
            'productos': []
        }
        
        # Obtener categorías
        cursor.execute("SELECT * FROM inventario_categoria ORDER BY id")
        for row in cursor.fetchall():
            backup_data['categorias'].append(dict(row))
        
        # Obtener productos
        cursor.execute("""
            SELECT p.*, c.nombre as categoria_nombre 
            FROM inventario_producto p 
            JOIN inventario_categoria c ON p.categoria_id = c.id 
            ORDER BY p.id
        """)
        
        for row in cursor.fetchall():
            producto = dict(row)
            # Convertir tipos para JSON
            if producto['fecha_actualizacion']:
                producto['fecha_actualizacion'] = producto['fecha_actualizacion'].isoformat()
            
            backup_data['productos'].append(producto)
        
        cursor.close()
        conn.close()
        
        with open('/app/datos_backup.json', 'w', encoding='utf-8') as f:
            json.dump(backup_data, f, indent=2, ensure_ascii=False, default=str)
        
        print("✅ Backup JSON creado: datos_backup.json")
        print(f"   - Categorías: {len(backup_data['categorias'])}")
        print(f"   - Productos: {len(backup_data['productos'])}")
        
        return True
        
    except Exception as e:
        print(f"❌ Error creando backup JSON: {e}")
        return False

if __name__ == "__main__":
    print("🚀 Generando archivos de transferencia...")
    print()
    
    sql_ok = crear_sql_insercion()
    json_ok = crear_json_backup()
    
    if sql_ok and json_ok:
        print("\n🎉 Archivos de transferencia generados exitosamente")
        print("📁 Archivos creados:")
        print("   - datos_transferencia.sql (para PostgreSQL)")
        print("   - datos_backup.json (formato universal)")
    else:
        print("\n❌ Hubo errores durante la generación")